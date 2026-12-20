# Lab 02 - Combinational and Sequential Logic

## Objective
To design and implement combinational and sequential
digital circuits using Verilog and VHDL on an FPGA.

## Hardware and Software
- FPGA Board: DE10-Standard
- Software: Intel Quartus Prime
- Languages: Verilog HDL and VHDL

## Laboratory Exercises

| Exercise | Description |
|----------|-------------|
| Ex1 | Seven-Segment Display Decoder |
| Ex2 | 4-bit Arithmetic Logic Unit |
| Ex3 | Latches, Flip-Flops and Registers |
| Ex4 | Digital Stopwatch using Verilog |
| Ex5 | Knight Rider and 8-bit LFSR |
| Ex6 | Digital Stopwatch using VHDL BCD Counters |

## Implementation

The designs are adapted to the DE10-Standard FPGA,
using its switches, push buttons, LEDs, seven-segment
displays, and 50 MHz clock.

Experiment 6 uses a mixed-language design combining
Verilog and VHDL modules.

## Project Structure

- `rtl/`: Verilog and VHDL source files
- `quartus/`: FPGA pin assignments and timing constraints
- `simulation/`: Testbenches and simulation instructions
- `lab2_de10.qpf`: Quartus project file
- `lab2_de10.qsf`: Quartus project settings

## FPGA Implementation

1. Open `lab2_de10.qpf` in Quartus Prime.
2. Select the required top-level entity
   from `lab2_ex1` to `lab2_ex6`.
3. Compile the project.
4. Program the DE10-Standard FPGA.
5. Verify the circuit using the board inputs and outputs.

## Verification

Testbenches are provided for checking combinational
and sequential circuits. Experiment 6 uses mixed-language
compilation in Quartus.

## Author
- Name: Truong Duy Khang
- University: International University, VNU-HCM
