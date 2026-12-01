# Neuromorphic SSAN Accelerator on AMD-Xilinx PYNQ-Z2

This repository contains the streamlined hardware and software implementation of the Spiking Systolic Attention Network (SSAN) deployed on the AMD-Xilinx PYNQ-Z2 (Zynq-7020 SoC) for real-time edge ECG arrhythmia classification.

## Key Features

- **Pure Verilog HDL (No HLS)**: Designed completely at the register-transfer level in Verilog, without Vivado HLS or Vitis HLS.
- **No ILA / VIO Overhead**: Production synthesis without debug cores for minimal resource utilization.
- **Zero DSP Slices**: Uses power-of-two (Po2) bit shifts to eliminate hardware multiplier utilization (0 DSPs).
- **Ultra-Low Dynamic Power**: 37.0 mW dynamic logic power consumption.
- **Fast Inference**: <= 1.019 ms latency per heartbeat via 100 MHz AXI DMA.
- **Dynamic Timestep Controller (DTC)**: Early-exit mechanism saving over 68% dynamic energy on regular sinus beats.
- **Hardware Diagnostic Studio**: Interactive desktop application (`pynq_cardiac_classifier.py`) interfacing with the board.

---

## Directory Organization

```
SSAN-PYNQZ2-Clean/
├── rtl/
│   ├── ssan_accelerator_top.v          # Top-level Verilog RTL accelerator with AXI4-Stream
│   ├── ssan_weights_rom.v              # Block RAM / ROM weight storage module
│   ├── tb_ssan_accelerator.v           # Verilog behavioral testbench
│   └── model_classical_ssan_weights.hex# Quantized weights loaded via $readmemh
│
├── vivado/
│   ├── create_ssan_block_design.tcl    # Block design script (PS7 + AXI DMA + SSAN @ 100 MHz)
│   ├── build_full_pynqz2_bitstream.tcl # Automated batch synthesis & place-and-route
│ 
│
├── src/
│   ├── importantonlymit_paper_ready_v4.py         # SSAN training and algorithmic reference
│   ├── export_weights_hex.py           # Exports PyTorch weights to Q4.12 hex tables
│  
│
├── data/
│   ├── arrhythmia_challenge_test_dataset.npz # Primary clinical evaluation dataset
│   └── gan_synthetic_test_dataset.npz        # Supplementary evaluation dataset
│
├── pynq/
│   ├── test_pynqz2_board.py      # Command-line AXI DMA hardware benchmark runner
│   ├── ssan_pynqz2_top.bit             # Synthesized FPGA bitstream (4.04 MB)
│   └── ssan_pynqz2_top.hwh             # Hardware handoff metadata file
└── results/
    ├── hardware_results_beat_by_beat.csv# Beat-by-beat verification log
    ├── ssan_utilization.rpt            # Post-implementation resource utilization
    └── ssan_standalone_saif_power.rpt  # SAIF vector-based power report (37 mW)
├── pynq_cardiac_classifier.py      # Main Hardware Diagnostic Studio UI
```

---

## Quick Start

### 1. Install Host Dependencies
```bash
pip install -r requirements.txt
```

### 2. Run Hardware Diagnostic Studio
To start the hardware interface connecting to your PYNQ-Z2 board:
```bash
python pynq/pynq_cardiac_classifier.py
```

### 3. Run Batch Benchmark on Board
To execute the automated AXI DMA streaming benchmark on the PYNQ-Z2:
```bash
sudo python3 pynq/test_pynqz2_board.py
```

### 4. Build FPGA Bitstream (Vivado)
To synthesize and generate the bitstream from raw Verilog:
```bash
vivado -mode batch -source vivado/build_full_pynqz2_bitstream.tcl
```
