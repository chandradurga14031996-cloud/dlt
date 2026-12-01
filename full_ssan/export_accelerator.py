"""Export a strict SSAN checkpoint and compare the deployed fixed-point kernel to PyTorch."""
import argparse
import json
import math
from pathlib import Path
import shlex
import subprocess
import sys
import tempfile

import numpy as np
import torch

from results import metrics, sha

ROOT = Path(__file__).resolve().parent


def checkpoint_model(path, raw_protocol):
    payload = torch.load(path, map_location="cpu", weights_only=True)
    state = payload.get("model_state_dict", payload)
    if not state or not all(isinstance(tensor, torch.Tensor) for tensor in state.values()):
        raise ValueError("Expected an SSAN state dictionary or checkpoint containing model_state_dict")
    if any(not torch.isfinite(tensor).all() for tensor in state.values()):
        raise ValueError("Checkpoint contains nonfinite parameters")
    enhanced = "ssa.se.fc1.weight" in state
    if enhanced:
        sys.path.insert(0, str(ROOT.parent / "SSANproject" / "Modeltrain"))
        from importantonlymit import Proposed_SSAN_Model
    else:
        sys.path.insert(0, str(ROOT.parent / "ref" / "src"))
        from importantonlymit_paper_ready_v4 import Proposed_SSAN_Model
    protocol = payload.get("protocol", raw_protocol)
    if not protocol:
        raise ValueError("Raw weights have no protocol provenance. Pass --raw-protocol with the known protocol.")
    if raw_protocol and payload.get("protocol") and raw_protocol != payload["protocol"]:
        raise ValueError("Supplied protocol contradicts checkpoint metadata")
    hp = payload.get("hyperparameters", {})
    model = Proposed_SSAN_Model(max_timesteps=hp.get("T_max", 10),
                                early_exit_t=hp.get("early_exit_t", 3),
                                beta=hp.get("beta", 0.9))
    model.load_state_dict(state, strict=True)
    model.eval()
    return model, enhanced, protocol


def values(tensor):
    return tensor.detach().cpu().numpy().astype(np.float64)


def bn(layer):
    scale = values(layer.weight) / np.sqrt(values(layer.running_var) + layer.eps)
    return scale, values(layer.bias) - scale * values(layer.running_mean)


class Header:
    def __init__(self, output, fractional_bits, weight_bits):
        self.output = output
        self.fractional_bits = fractional_bits
        self.weight_bits = weight_bits
        self.unit = 1 << fractional_bits
        self.lines = [
            "#pragma once", "#include <cstdint>", "#ifdef SSAN_HLS", "#include <ap_int.h>",
            f"using PackedWeight = ap_uint<{4 * weight_bits}>;", "#else",
            "using PackedWeight = uint64_t;", "#endif",
            f"constexpr int fractional_bits = {fractional_bits};",
            f"constexpr int weight_bits = {weight_bits};",
        ]

    def fixed(self, floating):
        data = np.asarray(floating, dtype=np.float64)
        encoded = np.copysign(np.floor(np.abs(data) * self.unit + .5), data)
        if not np.isfinite(encoded).all() or np.any(encoded < -(1 << 31)) or np.any(encoded >= 1 << 31):
            raise ValueError("Fixed-point coefficient or input outside signed INT32 range")
        return encoded.astype(np.int32)

    def array(self, name, data, dtype="int32_t"):
        data = np.asarray(data).ravel()
        self.lines.append(f"static const {dtype} {name}[{len(data)}] = {{")
        for start in range(0, len(data), 12):
            row = data[start:start + 12]
            fmt = (lambda x: f"0x{int(x):x}ULL") if dtype == "PackedWeight" else str
            self.lines.append("    " + ", ".join(map(fmt, row)) + ",")
        self.lines.append("};")

    def fixed_array(self, name, data):
        self.array(name, self.fixed(data))

    def dense(self, name, weight, bias):
        magnitude = np.abs(weight).max(axis=1)
        limit = (1 << (self.weight_bits - 1)) - 1
        shift = np.zeros(len(weight), dtype=int)
        nonzero = magnitude > 0
        shift[nonzero] = np.floor(np.log2(limit) - np.log2(magnitude[nonzero])).clip(0, 30).astype(int)
        scaled = weight * np.exp2(shift[:, None])
        integer = np.copysign(np.floor(np.abs(scaled) + .5), scaled)
        if not np.isfinite(integer).all() or np.abs(integer).max() > limit:
            raise ValueError(f"{name} exceeds packed weight range")
        mask = (1 << self.weight_bits) - 1
        packed = np.zeros((len(weight), (weight.shape[1] + 3) // 4), dtype=np.uint64)
        for lane in range(4):
            coefficients = integer[:, lane::4].astype(np.int64)
            packed[:, :coefficients.shape[1]] |= (coefficients & mask).astype(np.uint64) << (lane * self.weight_bits)
        self.array(name + "_weight", packed, "PackedWeight")
        self.array(name + "_shift", shift, "uint8_t")
        self.fixed_array(name + "_bias", bias)

    def write(self):
        self.output.write_text("\n".join(self.lines) + "\n", encoding="ascii")


def export_parameters(model, enhanced, header, fixed_steps):
    step = model.early_exit_t if enhanced else model.early_exit_t + 1
    if not 1 <= step <= model.T_max <= 15:
        raise ValueError("Unsupported timestep policy")
    bounds = (0.90, 1.10) if enhanced else (0.85, 1.15)
    header.lines.extend([
        f"#define SSAN_ENHANCED {int(enhanced)}",
        f"constexpr unsigned max_timesteps = {model.T_max};",
        f"constexpr unsigned exit_step = {0 if fixed_steps else step};",
        f"constexpr unsigned min_normal_spikes = {3 if enhanced else 2};",
        f"constexpr int rr_min = {math.ceil(bounds[0] * header.unit)};",
        f"constexpr int rr_max = {math.floor(bounds[1] * header.unit)};",
        f"constexpr int beta_fixed = {header.fixed(model.lif1.beta).item()};",
    ])
    for prefix, layer, norm in (("conv1", model.c1, model.bn1), ("conv2", model.c2, model.bn2)):
        scale, bias = bn(norm)
        weights = values(layer.weight) * scale[:, None, None]
        encoded = header.fixed(weights).reshape(len(scale), -1).astype(np.int64)
        if prefix == "conv1" and np.any(np.abs(encoded).sum(axis=1) >= (1 << 31)):
            raise ValueError("First convolution cannot safely accumulate unrestricted INT32 input")
        header.array(prefix + "_weight", encoded)
        header.fixed_array(prefix + "_bias", values(layer.bias) * scale + bias)
    for prefix, layer in (("query", model.ssa.q), ("key", model.ssa.k), ("value", model.ssa.v)):
        header.fixed_array(prefix + "_weight", values(model.ssa.po2_quant(layer.weight)))
        header.fixed_array(prefix + "_bias", values(layer.bias))
    for name, data in zip(("attention_scale", "attention_bias"), bn(model.ssa.bn_attn)):
        header.fixed_array(name, data)
    if enhanced:
        for name, layer in (("se1", model.ssa.se.fc1), ("se2", model.ssa.se.fc2)):
            header.dense(name, values(layer.weight), values(layer.bias))

    # Compose the affine backbone projection and fusion BN with each downstream
    # linear head. This avoids storing fc_flat and running it on every timestep.
    scale, intercept = bn(model.bn_fused)
    projection = scale[:480, None] * values(model.fc_flat.weight)
    intercept[:480] += scale[:480] * values(model.fc_flat.bias)

    def fused_head(name, layer):
        weights = values(layer.weight)
        matrix = np.concatenate((weights[:, :480] @ projection, weights[:, 480:] * scale[480:]), axis=1)
        header.dense(name, matrix, values(layer.bias) + weights @ intercept)

    fused_head("stage1", model.s1_head)
    specialist = model.stage2_specialist
    fused_head("specialist1", specialist[0])
    header.lines.append(f"constexpr int specialist_width = {specialist[0].out_features};")
    for name, data in zip(("specialist1_bn_scale", "specialist1_bn_bias"), bn(specialist[2])):
        header.fixed_array(name, data)
    if enhanced:
        header.dense("specialist2", values(specialist[4].weight), values(specialist[4].bias))
        for name, data in zip(("specialist2_bn_scale", "specialist2_bn_bias"), bn(specialist[6])):
            header.fixed_array(name, data)
        fused_head("residual", model.stage2_residual)
    final = specialist[8 if enhanced else 4]
    header.dense("final", values(final.weight), values(final.bias))

    for fn, bits, enabled in (("gelu", 8, True), ("sigmoid", 8, enhanced)):
        if not enabled:
            continue
        points = np.linspace(-8, 8, 16 * (1 << bits) + 1, dtype=np.float64)
        tensor = torch.from_numpy(points)
        out = torch.sigmoid(tensor) if fn == "sigmoid" else torch.nn.functional.gelu(tensor)
        header.lines.append(f"constexpr int {fn}_table_bits = {bits};")
        header.fixed_array(f"{fn}_table", values(out))
    header.write()


def evaluate(model, enhanced, fixed_steps, x, rr):
    predictions = []
    with torch.inference_mode():
        for first in range(0, len(x), 64):
            ecg = torch.as_tensor(x[first:first+64], dtype=torch.float32).unsqueeze(1)
            rhythm = torch.as_tensor(rr[first:first+64], dtype=torch.float32)
            if fixed_steps and not enhanced:
                result = model.forward_batch_fast(ecg, rhythm)
            else:
                result = model(ecg, rhythm)
            prediction = result[0] if isinstance(result, tuple) else result
            predictions.extend(prediction.tolist())
    return np.asarray(predictions, dtype=np.int32)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--checkpoint", required=True, type=Path)
    parser.add_argument("--data", required=True, type=Path,
                        help="NPZ with waveforms [N,180], rr_features [N,6], and labels [N]")
    parser.add_argument("--out", required=True, type=Path)
    parser.add_argument("--raw-protocol", help="Provenance of a raw state dictionary, e.g. intra-patient")
    parser.add_argument("--weight-bits", type=int, choices=(8, 10, 12, 14, 16), default=12)
    parser.add_argument("--fractional-bits", type=int, choices=range(14, 23), default=18)
    parser.add_argument("--fixed-steps", action="store_true")
    parser.add_argument("--sample-limit", type=int, help="Smoke subset only. Omit for the full set.")
    parser.add_argument("--cxx", default="g++", help="Host C++ compiler command")
    args = parser.parse_args()
    if sys.byteorder != "little":
        raise ValueError("This host validation format requires a little-endian system")
    model, enhanced, protocol = checkpoint_model(args.checkpoint, args.raw_protocol)
    torch.set_num_threads(2)
    with np.load(args.data, allow_pickle=False) as data:
        x, rr, labels = (data[key] for key in ("waveforms", "rr_features", "labels"))
    if labels.ndim != 1 or labels.dtype.kind not in "iu" or not len(labels) or not np.isin(labels, range(4)).all():
        raise ValueError("Expected nonempty labels in N/S/V/F order with codes 0/1/2/3")
    if x.shape != (len(labels), 180) or rr.shape != (len(labels), 6):
        raise ValueError("ECG and RR features must be aligned with labels")
    if args.sample_limit is not None:
        if not 0 < args.sample_limit <= len(labels):
            raise ValueError("--sample-limit must select a nonempty subset")
        x, rr, labels = (item[:args.sample_limit] for item in (x, rr, labels))
    labels = labels.astype(np.int64)

    args.out.mkdir(parents=True, exist_ok=False)
    header = Header(args.out / "parameters.hpp", args.fractional_bits, args.weight_bits)
    export_parameters(model, enhanced, header, args.fixed_steps)
    packets = header.fixed(np.concatenate((x, rr), axis=1))
    with tempfile.TemporaryDirectory() as tmp:
        exe = Path(tmp) / ("ssan.exe" if sys.platform == "win32" else "ssan")
        subprocess.run([*shlex.split(args.cxx), "-std=c++11", "-O2", "-I", str(args.out),
                        str(ROOT / "hls" / "ssan.cpp"), "-o", str(exe)], check=True)
        run = subprocess.run([str(exe)], input=packets.tobytes(), stdout=subprocess.PIPE, check=True)
    words = np.frombuffer(run.stdout, dtype="<u4")
    if len(words) != len(labels) or not np.all((words & 0xffff8000) == 0x53530000):
        raise ValueError("Unexpected native kernel output frame")
    fixed = (words & 3).astype(np.int32)
    steps = ((words >> 4) & 15).astype(np.int32)
    if args.fixed_steps and enhanced:
        model.early_exit_t = model.T_max + 1
    reference = evaluate(model, enhanced, args.fixed_steps, x, rr)
    np.savez_compressed(args.out / "packets.npz", hardware_packets=packets, labels=labels,
                        fixed_words=words, cpu_predictions=reference)
    # Exercise both exit and full-length AXI frames in HLS C simulation when present.
    early = np.flatnonzero(steps < model.T_max)[:8]
    full = np.flatnonzero(steps == model.T_max)[:8]
    indices = np.concatenate((early, full))
    if len(indices) == 0:
        raise ValueError("Accelerator returned invalid timestep counts")
    with (args.out / "axis_vectors.txt").open("w", encoding="ascii") as stream:
        stream.write(f"{len(indices)}\n")
        for i in indices:
            stream.write(f"{words[i]} " + " ".join(map(str, packets[i])) + "\n")
    summary = {
        "checkpoint_sha256": sha(args.checkpoint),
        "dataset_sha256": sha(args.data),
        "architecture": "enhanced_se_residual" if enhanced else "standard",
        "checkpoint_protocol": protocol,
        "test_set_note": "Supply the original prepared test set. Dataset provenance is external.",
        "validation_scope": "native C++ fixed-point kernel, no FPGA or power measurement",
        "smoke_subset": args.sample_limit is not None,
        "beats": len(labels),
        "fixed_steps": args.fixed_steps,
        "fractional_bits": args.fractional_bits,
        "weight_bits": args.weight_bits,
        "parameters_sha256": sha(header.output),
        "packets_sha256": sha(args.out / "packets.npz"),
        "mean_steps_fixed": float(steps.mean()),
        "cpu_prediction_agreement": float(np.mean(fixed == reference)),
        "float_cpu": metrics(labels, reference),
        "fixed_cpu": metrics(labels, fixed),
    }
    (args.out / "manifest.json").write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(summary, indent=2))


if __name__ == "__main__":
    main()
