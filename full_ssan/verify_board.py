"""Compare the full SSAN overlay with the fixed-point and PyTorch CPU references."""
import argparse
import json
from pathlib import Path
import platform
import time

import numpy as np

from results import metrics, sha


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bit", required=True, type=Path)
    parser.add_argument("--packets", required=True, type=Path)
    parser.add_argument("--out", required=True, type=Path)
    parser.add_argument("--warmup", type=int, default=10)
    args = parser.parse_args()
    if platform.machine().lower() not in ("armv7l", "aarch64"):
        parser.error("Run this on the PYNQ board")
    if args.warmup < 0:
        parser.error("Warmup must be nonnegative")
    hwh = args.bit.with_suffix(".hwh")
    manifest = args.bit.with_suffix(".manifest.json")
    bit_hash, hwh_hash = sha(args.bit), sha(hwh)
    export = json.loads(manifest.read_text(encoding="utf-8"))
    packets_hash = sha(args.packets)
    if packets_hash != export["packets_sha256"]:
        parser.error("Packet reference does not match the overlay build's export")
    with np.load(args.packets, allow_pickle=False) as data:
        packets = data["hardware_packets"]
        labels = data["labels"]
        fixed = data["fixed_words"]
        cpu = data["cpu_predictions"]
    if packets.shape != (len(labels), 186) or packets.dtype != np.dtype("<i4"):
        parser.error("Invalid 186-word signed INT32 packets")
    if not len(labels) or labels.ndim != 1 or fixed.shape != labels.shape or cpu.shape != labels.shape:
        parser.error("Invalid labels or predictions")
    if not np.isin(labels, range(4)).all() or not np.isin(cpu, range(4)).all():
        parser.error("Labels and predictions must use class IDs 0–3")
    args.out.mkdir(parents=True, exist_ok=False)

    from pynq import Overlay, allocate

    overlay = Overlay(str(args.bit))
    dma = overlay.axi_dma_0
    words = np.empty(len(labels), dtype=np.uint32)
    elapsed = np.empty(len(labels), dtype=np.float64)
    with allocate(shape=(186,), dtype=np.int32) as input_buffer, allocate(shape=(1,), dtype=np.uint32) as output_buffer:
        def infer(row):
            input_buffer[:] = row
            start = time.perf_counter_ns()
            dma.recvchannel.transfer(output_buffer)
            dma.sendchannel.transfer(input_buffer)
            dma.sendchannel.wait()
            dma.recvchannel.wait()
            word = int(output_buffer[0])
            ms = (time.perf_counter_ns() - start) / 1e6
            if word & 0xffff8000 != 0x53530000:
                raise RuntimeError(f"Invalid neural accelerator response: 0x{word:08x}")
            return word, ms

        for i in range(args.warmup):
            infer(packets[i % len(packets)])
        for i, row in enumerate(packets):
            words[i], elapsed[i] = infer(row)
            if (i + 1) % 500 == 0:
                print(f"{i + 1}/{len(packets)} beats", flush=True)

    predicted = (words & 3).astype(np.int32)
    steps = (words >> 4) & 15
    report = {
        "checkpoint_sha256": export["checkpoint_sha256"],
        "dataset_sha256": export["dataset_sha256"],
        "packets_sha256": packets_hash,
        "bit_sha256": bit_hash,
        "hwh_sha256": hwh_hash,
        "beats": len(labels),
        "fixed_steps": export["fixed_steps"],
        "mean_timesteps": float(steps.mean()),
        "cpu_prediction_agreement": float(np.mean(predicted == cpu)),
        "fixed_word_agreement": float(np.mean(words == fixed)),
        "float_cpu": metrics(labels, cpu),
        "fpga": metrics(labels, predicted),
        "latency_scope": "DMA submission through result read. Excludes preprocessing and buffer fill.",
        "mean_latency_ms": float(elapsed.mean()),
        "p95_latency_ms": float(np.percentile(elapsed, 95)),
        "dma_beats_per_second": float(1000 / elapsed.mean()),
    }
    np.savez_compressed(args.out / "board_predictions.npz", labels=labels, words=words, latency_ms=elapsed)
    (args.out / "summary.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(report, indent=2))
    if not np.array_equal(words, fixed):
        raise SystemExit("FPGA responses diverged from the fixed-point reference. See summary.json.")


if __name__ == "__main__":
    main()
