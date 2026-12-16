# 8-Bit-Processor
8-bit digital processor design, implementation and verification using Verilog HDL

# 8-bit Harvard Processor | Verilog and ASIC Design

Academic engineering portfolio | Electronics and Communication Engineering | IIITDM Kurnool

| Item | Details |
|---|---|
| Repository maintainer | Sumit Kumar |
| Repository | [8-Bit-Processor](https://github.com/Sumitk7800/8-Bit-Processor) |
| Domain | Verilog, RTL, computer architecture, simulation, ASIC synthesis |

## What this project does

Educational processor design with 8-bit datapath, 32-bit instructions, 64-word instruction memory and 256-byte data memory.

## Objectives

- Document the engineering design and its intended operation.
- Make the implementation and available evidence accessible for technical review.

## System architecture

```text
Instruction memory → decode/register files → datapath → data memory
```

## Working principle

The supplied RTL supports MOV, LLSH, ADD and STORE. The demonstration computes (3 << 2) + (2 << 3) and stores the result at address 50.

## Key results

The original report shows 28 (0x1C). The extracted testbench produces a VCD but does not assert the result. Simulation has not been independently rerun. The report documents 45 nm Genus synthesis and Innovus physical design.

## Names used in this repository

`Processor_Top` — top module; `tb_processor` — testbench. Original report credited to Saksham Gupta, submitted to Prof. Md. Asan Basiri. Repository maintainer: Sumit Kumar. Contribution and publication permission require confirmation.

## Repository layout

- [rtl](rtl/) — split Verilog modules
- [testbench](testbench/) — simulation stimulus
- [synthesis](synthesis/) — adapted Tcl
- [results](results/) — historical images
- [docs](docs/) — original report
- [original_source](original_source/) — original extracted listings

## How to reproduce

From the repository root:

```bash
iverilog -g2012 -s tb_processor -o processor_sim rtl/*.v testbench/tb_processor.v
vvp processor_sim
gtkwave dump.vcd
```
Inspect `uut.dmem_inst.mem_array[50]`. For Genus, set `GENUS_LIB_DIR` to the authorized library directory and run `synthesis/script.tcl`. Do not compile original combined RTL alongside split modules.

## Skills demonstrated by the project

Verilog, RTL, computer architecture, simulation, ASIC synthesis.

## Acknowledgement

Academic context: Department of ECE, IIITDM Kurnool. Original contributors and third-party materials retain their respective attribution and rights.

## License

No open-source license is declared in this README. Obtain permission from the relevant rights holders before reuse or redistribution.
