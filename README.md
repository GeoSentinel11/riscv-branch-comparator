# RISC-V Branch Comparator

## Overview
A 32-bit combinational branch comparator designed using Verilog HDL.
It evaluates RISC-V conditional branch instructions and generates
a branch_taken signal.

## Supported Branch Instructions

| funct3 | Instruction | Operation |
|--------|-------------|-----------|
| 000 | BEQ | Equal |
| 001 | BNE | Not Equal |
| 100 | BLT | Signed Less Than |
| 101 | BGE | Signed Greater Than or Equal |
| 110 | BLTU | Unsigned Less Than |
| 111 | BGEU | Unsigned Greater Than or Equal |

## Architecture
- 32-bit input operands
- 3-bit branch funct3 control input
- Combinational comparison logic
- 1-bit branch_taken output
- Default handling for unsupported funct3 values

## Verification
A Verilog testbench was developed to verify all six
supported branch operations and invalid funct3 handling.

- Icarus Verilog: Compilation successful
- Functional simulation: 7 tests passed
- GTKWave: Waveform inspected
- Verilator: Lint passed with -Wall

## Project Structure

- rtl/ : Branch comparator RTL
- testbench/ : Verilog testbench
- simulation/ : Simulation executable
- waveforms/ : VCD waveform output

## Tools Used
- Verilog HDL
- Icarus Verilog
- GTKWave
- Verilator
- Ubuntu on WSL2

## How to Run

Compile:
iverilog -g2012 -Wall -o simulation/branch_sim rtl/branch_comparator.v testbench/tb_branch_comparator.v

Run:
vvp simulation/branch_sim

Open waveform:
gtkwave waveforms/branch_comparator.vcd

Lint:
verilator --lint-only -Wall rtl/branch_comparator.v
