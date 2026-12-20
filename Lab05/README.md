# Lab 05 - Single-Cycle MIPS Processor

## Objective

To design, implement, and verify a 32-bit single-cycle
MIPS processor using Verilog HDL on an FPGA.

## Hardware and Software

- FPGA Board: DE10-Standard
- FPGA Device: Cyclone V
- Software: Intel Quartus Prime
- Simulation: Questa/ModelSim and Icarus Verilog
- Language: Verilog HDL

## Laboratory Experiments

| Experiment | Description |
|------------|-------------|
| Ex1 | CPU Building Blocks |
| Ex2 | Control Unit |
| Ex3 | Datapath Design and Integration |
| Ex4 | Complete Single-Cycle MIPS Processor |
| Ex5 | FPGA Implementation on DE10-Standard |
| Ex6 | Instruction Set Extension: BNE and ORI |

## Processor Architecture

The processor consists of a control unit, datapath,
ALU, register file, instruction memory, data memory,
program counter, and supporting logic modules.

The base processor supports arithmetic, logical,
memory access, branch, and jump instructions.

Experiment 6 extends the processor to support the
BNE and ORI instructions.

## Project Structure

- `rtl/`: Base processor RTL source files
- `tb/`: Testbenches and test vectors
- `board/`: FPGA top-level design and timing constraints
- `quartus/`: Quartus project and pin assignments
- `prog/`: MIPS assembly programs and memory files
- `sim/`: Simulation scripts and test data
- `exp6/`: Extended processor implementation

## FPGA Implementation

1. Open `quartus/lab5_de10.qpf` in Quartus Prime.
2. Select `lab5_de10_top` as the top-level entity.
3. Compile the design.
4. Program the DE10-Standard FPGA.
5. Verify processor operation using switches,
   push buttons, LEDs, and seven-segment displays.

## Verification

The testbenches are used to verify individual processor
components, the control unit, and the integrated datapath.

Simulation waveforms and FPGA implementation results
are documented separately when available.

The Experiment 6 RTL is maintained separately
from the base processor.

## Author

- Name: Truong Duy Khang
- University: International University, VNU-HCM
