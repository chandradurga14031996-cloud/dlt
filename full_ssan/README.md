# Full SSAN on PYNQ-Z2

This accelerator uses the trained waveform and RR model. It supports the
standard SSAN in `ref/src/importantonlymit_paper_ready_v4.py` and the enhanced
SE and residual specialist in `SSANproject/Modeltrain/importantonlymit.py`.
The legacy RR-only overlay has a different payload format and stays available
for comparison.

## 1. Reproduce the CPU result, then export

Use the exact intra-patient checkpoint that produced the CPU result and the same
prepared holdout. The bundled `ssan_mitbih_model.pth` is an inter-patient model.
The enhanced training script writes its intra-patient weights to
`ssan_trained_model.pth`. A filename alone cannot establish provenance.

The prepared NPZ must contain `waveforms` (N × 180), `rr_features` (N × 6), and
`labels` (N, integer class IDs N/S/V/F = 0/1/2/3). Supply the original
floating-point features, before the legacy Q4.4 packet conversion. The tools
require Python with CPU PyTorch, NumPy, scikit-learn, matplotlib, seaborn and a
C++11 compiler (`g++` by default). Run the command from the repository root.

```powershell
python full_ssan/export_accelerator.py --checkpoint C:/SSAN/ssan_trained_model.pth --raw-protocol intra-patient --data C:/SSAN/intra_holdout.npz --out C:/SSAN/models/fixed10 --fixed-steps
```

This evaluates the floating-point model and the same fixed-point C++ function
used for HLS, writes a complete parameter header and creates board test packets.
The manifest reports accuracy, four-class macro F1, N/S/V/F F1, confusion matrix,
and prediction agreement. Start with a development validation set to select
precision. Use `--weight-bits 16` only if the 12-bit default loses unacceptable
accuracy and the routed design has space. The arithmetic uses row-specific
binary scales and `--fractional-bits 18` by default.

Then repeat without `--fixed-steps` into a different export directory to use
the checkpoint architecture's historical early-exit rule. The enhanced model
checks at step 3 by default. The standard model uses zero-based indexing and
checks at step 4 by default. Compare fixed-step and early-exit accuracy and
abnormal F1 on development data before selecting a design and evaluating the
untouched test set. The historical CPU score may use early exit so reproduce
that CPU configuration for the final comparison as well.

## 2. Build the overlay with Vivado HLS and Vivado 2018.2

Install the PYNQ-Z2 board files. Open a PowerShell session with both Vivado
2018.2 executables on its PATH. Set the following to fresh directories.

```powershell
$env:SSAN_PARAMETERS = 'C:/SSAN/models/fixed10'
$env:SSAN_HLS_PROJECT = 'C:/SSAN/build/hls_fixed10'
$env:SSAN_VIVADO_PROJECT = 'C:/SSAN/build/vivado_fixed10'
$env:SSAN_CLOCK_MHZ = '100'
vivado_hls -f full_ssan/vivado/build_hls.tcl
vivado -mode batch -source full_ssan/vivado/build_ssan.tcl
```

The HLS build runs an AXI framing C simulation before synthesis. The Vivado Tcl
configures zero DSP synthesis, runs power optimization, and checks
post-route setup/hold timing and DSP count. It exports the bitstream with its
matching HWH and model manifest. If a design fails the resource or timing check,
inspect the HLS and Vivado reports. Wider weights consume more ROM. A lower
clock may make timing easier to close but changes the latency and power
comparison. Keep a separate build directory for each setting.

## 3. Validate on PYNQ-Z2

Copy `verify_board.py`, `results.py`, the generated `packets.npz`, and the
three overlay files to the board. The AXI stream input accepts 186 signed
32-bit words with the exported fractional format. The signed scaling is in the
export manifest. The result is one word containing a full-model signature,
timestep count, and class ID.

```bash
python3 verify_board.py --bit ssan_full_top.bit --packets packets.npz --out board_fixed10
```

Run for both fixed-step and early-exit overlays using their own manifests and
packet files. Require exact word agreement with the fixed-point kernel before
interpreting accuracy or latency. The verifier times DMA submission through
output read and reports the board's accuracy and F1 against the same labels.
For a power comparison, use the same board and workload rate for both overlays.
Record total board-input power at idle and under sustained inference with an
external meter. At the same measurement scope, energy per beat is average
power divided by measured beats per second. Record Vivado's routed power
estimate separately.

## Implemented optimizations

- Fold inference batch normalization into convolution coefficients. Compute
  the first convolution once per beat and reuse it across timesteps.
- Use spike-gated adds for binary Conv2 and the learned power-of-two Q/K/V
  projections. Compute linear attention with K/V bitmap population counts,
  followed by Q-controlled additions.
- Compose the large feature projection with the downstream affine heads.
  Accumulate attention features across time for the specialist and run the
  specialist only for beats that reach it.
- Pack four coefficients per ROM word with four parallel MAC lanes, use
  wider accumulators, and use lookup tables for GELU and optional SE sigmoid.
- Wait for input when idle. On qualifying Normal beats, exit the timestep
  loop immediately and bypass the specialist. The timestep reduction is a
  computation count. Measure board input to determine the energy saved.
