# 8-bit Harvard Processor

Academic end-semester ASIC design project, IIITDM Kurnool. Extracted from the supplied report credited to Saksham Gupta (524ec0002), submitted to Prof. Md. Asan Basiri. Confirm permission and contributor attribution before publishing.

## Overview
8-bit datapath, 32-bit instructions, 64-word instruction memory, replicated 32-entry register files, 256-byte data memory, and MOV, LLSH, ADD and STORE operations. The report documents Cadence Genus synthesis using a 45 nm library and Cadence Innovus physical design.

## Demonstration
The supplied testbench loads A=3 and B=2, computes `(A << 2) + (B << 3) = 28 (0x1C)` and stores it at address 50. The report's console screenshot shows 28. The report title expression mentions squares, but the supplied RTL does not implement multiplication or squaring. The extracted testbench dumps a VCD and does not print or assert the result.

![Reported waveform](results/simulation/01_waveform.png)

![Reported console output](results/simulation/02_console_output.png)

![Reported final layout](results/physical_design/13_final_layout.png)

## Repository structure
- `rtl/`: seven separate Verilog modules; top is `Processor_Top`.
- `testbench/`: extracted testbench.
- `synthesis/`: adapted Genus Tcl script.
- `results/`: 13 original embedded images, separated by design stage.
- `docs/`: original report.
- `original_source/`: combined RTL and original Tcl, with PDF typography normalized. Do not compile these alongside `rtl/`.

## Simulation (Icarus Verilog)
From the repository root:

```sh
iverilog -g2012 -s tb_processor -o processor_sim rtl/*.v testbench/tb_processor.v
vvp processor_sim
gtkwave dump.vcd
```
Inspect `uut.dmem_inst.mem_array[50]` for the stored result. Simulation has not been independently run in this extraction environment.

## Synthesis
Set `GENUS_LIB_DIR` to the directory containing the authorized `fast_vdd1v0_basicCells.lib` library. Run the adapted `synthesis/script.tcl` from the repository root in Cadence Genus. The library, generated netlist, SDC, GDSII and Innovus scripts are not included in the supplied PDF and are not fabricated here.

## Extraction notes
PDF line numbers removed, wrapped lines joined, Verilog literals and Tcl paths normalized. The original combined RTL contains a duplicated `.data_out` connection in the data memory instance; the split RTL removes the duplicate. The adapted Tcl reads all split RTL modules and uses a configurable library path. No other intentional logic changes were made. The report's claims about squaring, hardwired R0 and other architecture details are not all supported by the actual listing. Screenshots are historical results, not newly generated verification.
