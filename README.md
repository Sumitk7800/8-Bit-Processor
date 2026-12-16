
# Design and Implementation of an 8-Bit Harvard Architecture Processor

Academic Engineering Project | Department of Electronics and Communication Engineering | Indian Institute of Information Technology, Design and Manufacturing (IIITDM) Kurnool.

| Parameter | Details |
|---|---|
| Repository Maintainer | Sumit Kumar (124EC0014) |
| Project Domain | VLSI and Digital System Design |
| Architecture | Harvard Architecture |
| Data Width | 8-bit |
| Instruction Width | 32-bit |
| Design Language | Verilog HDL |
| Technology | 45 nm CMOS |
| Design Tools | Cadence Genus and Innovus |
| Design Methodology | RTL-to-Physical Design |
| Institute | IIITDM Kurnool |

## What this project does

This project presents the design and implementation of an 8-bit processor based on Harvard architecture using Verilog HDL. The processor uses separate instruction and data memories, enabling independent storage of program instructions and data. It integrates essential digital processing components, including instruction decoding, register files, arithmetic and logical operations, and memory interfaces.

The project demonstrates the fundamental operation of a digital processor, from instruction execution and functional simulation to ASIC synthesis and physical design. It provides practical exposure to processor architecture, RTL development, digital verification and semiconductor design methodologies using industry-standard EDA tools.

## Objectives

The primary objective of this project is to understand and implement the fundamental architecture of a digital processor and explore the complete digital VLSI design methodology.

- Design an 8-bit processor using Verilog HDL.
- Understand and implement Harvard architecture.
- Develop instruction decoding, register and datapath modules.
- Implement arithmetic, shift and data transfer operations.
- Verify processor functionality using a Verilog testbench.
- Study RTL synthesis using Cadence Genus.
- Explore placement and routing using Cadence Innovus.
- Understand the RTL-to-physical-design workflow using 45 nm technology.

## Working Principle

The processor operates by fetching instructions from a dedicated instruction memory and decoding them to identify the required operation. The instruction decoder determines the necessary operands and control signals, while the register files provide the data required by the processing unit.

The datapath performs the specified arithmetic, logical or data transfer operation according to the decoded instruction. The generated result is subsequently written to the appropriate register or stored in the data memory, depending on the instruction.

The implemented instruction set includes MOV, LLSH, ADD and STORE operations. The processor uses an 8-bit datapath, 32-bit instructions, a 64-word instruction memory and a 256-byte data memory.

### Processor Execution Flow

    Instruction Memory
            |
            v
    Instruction Fetch and Decode
            |
            v
    Register Files and Control Signals
            |
            v
    Arithmetic and Processing Datapath
            |
            v
    Result Generation
            |
            v
    Register / Data Memory

## Key Results

The processor design demonstrates the execution of arithmetic, shift and memory storage instructions through RTL simulation. The supplied demonstration program performs a sequence of operations involving left shifts and addition, followed by storing the calculated result in data memory.

The original project report documents the functional simulation, RTL synthesis and physical design stages using Cadence tools and 45 nm CMOS technology.

| Parameter | Result |
|---|---|
| Processor Data Width | 8-bit |
| Instruction Width | 32-bit |
| Instruction Memory | 64 words |
| Data Memory | 256 bytes |
| Supported Instructions | MOV, LLSH, ADD, STORE |
| Demonstration Operation | (3 << 2) + (2 << 3) |
| Expected Decimal Output | 28 |
| Expected Hexadecimal Output | 0x1C |
| Result Storage Address | 50 |
| Technology Node | 45 nm |
| Synthesis Tool | Cadence Genus |
| Physical Design Tool | Cadence Innovus |

### Example of Processor Operation

| Operation | Calculation | Result |
|---|---|---|
| Load first operand | MOV 3 | 3 |
| Left shift | 3 << 2 | 12 |
| Load second operand | MOV 2 | 2 |
| Left shift | 2 << 3 | 16 |
| Addition | 12 + 16 | 28 |
| Store result | STORE at address 50 | 0x1C |

The expected result of the demonstration program is 28 (0x1C), stored at memory address 50, as documented in the original report. The supplied testbench generates simulation waveforms for inspection; independent verification of the result is not claimed here.

## How to Reproduce

The processor design can be reproduced using the Verilog source files, testbench, synthesis scripts and supporting documentation available in this repository.

| Step | Tool | Description |
|---|---|---|
| 1 | Verilog HDL | Review the processor architecture and RTL modules |
| 2 | Icarus Verilog | Compile the RTL design and testbench |
| 3 | VVP | Execute the functional simulation |
| 4 | GTKWave | Inspect the generated simulation waveforms |
| 5 | Cadence Genus | Perform RTL synthesis |
| 6 | Cadence Innovus | Perform physical design using the required setup |
| 7 | Design Reports | Review the available implementation results |

### RTL Compilation

    iverilog -g2012 -s tb_processor -o processor_sim rtl/*.v testbench/tb_processor.v

### Run Functional Simulation

    vvp processor_sim

### View Simulation Waveforms

    gtkwave dump.vcd

Inspect the processor signals and data memory location 50 to verify the expected output.

For ASIC synthesis, configure the required authorized 45 nm technology libraries and use the synthesis script available in the repository. Cadence physical design requires the appropriate licensed tools, technology files and design configuration.

## Repository Layout

The repository is organized into separate directories for RTL source code, verification, synthesis, implementation results and technical documentation. This structure makes the project easier to understand, reproduce and maintain.

    8-Bit-Processor/
    |
    |-- rtl/
    |   Verilog RTL source modules
    |
    |-- testbench/
    |   Functional simulation testbench
    |
    |-- synthesis/
    |   Cadence Genus synthesis scripts
    |
    |-- results/
    |   Simulation and implementation result images
    |
    |-- docs/
    |   Detailed technical project report
    |
    |-- original_source/
    |   Original extracted Verilog source listings
    |
    |-- README.md
        Project overview and technical documentation

### Directory Description

| Directory | Description |
|---|---|
| rtl/ | Processor design and Verilog source modules |
| testbench/ | Simulation stimulus and functional testing |
| synthesis/ | ASIC synthesis configuration and scripts |
| results/ | Available simulation and physical design results |
| docs/ | Project report and technical documentation |
| original_source/ | Original extracted source code |

## Skills Demonstrated by the Project

This project covers fundamental concepts of digital electronics, computer architecture and VLSI engineering. It demonstrates the relationship between processor-level functionality, RTL implementation, functional verification and physical design.

### RTL and Digital Design

- Verilog HDL programming
- RTL design methodology
- Digital logic design
- Processor architecture
- Harvard architecture
- Instruction decoding
- Register and memory organization
- Arithmetic and logical operations
- Datapath design

### Functional Verification

- Verilog testbench development
- Functional simulation
- Waveform analysis
- RTL debugging
- Instruction execution verification

### ASIC and Physical Design

- Cadence Genus synthesis
- Cadence Innovus physical design
- 45 nm CMOS technology
- Logic synthesis
- Placement and routing concepts
- RTL-to-physical-design methodology

### Engineering Documentation

- Technical report preparation
- Design result analysis
- Source code organization
- Git and GitHub version control
- Project documentation and reproducibility

## Acknowledgement

The academic work documented in this repository is associated with the Department of Electronics and Communication Engineering, IIITDM Kurnool.

Acknowledgement is extended to Prof. Md. Asan Basiri for academic guidance and to the department for providing access to the resources and EDA tools required for studying digital system design and VLSI implementation.

The original project report credits Saksham Gupta as its author. The original contributors retain their respective attribution and rights. This repository is maintained by Sumit Kumar.

## License

No open-source license is currently declared for this repository. The original source code, documentation and third-party materials remain subject to their respective ownership and usage rights.

Cadence software and associated technology libraries are separately licensed and are not distributed as part of this repository.
