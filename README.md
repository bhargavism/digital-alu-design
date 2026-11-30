# 8-bit Digital ALU Design using Verilog HDL

An educational combinational Arithmetic Logic Unit (ALU) RTL design with eight arithmetic, logical and shift operations and four status flags. Prepared with AI assistance as a student learning project. Live RTL simulation, FPGA synthesis and hardware implementation are pending.

## Architecture

![ALU architecture](docs/alu-block-diagram.svg)

Two 8-bit operands and a 3-bit opcode feed the combinational datapath. The operation selector chooses the result and associated flags. No clock or reset is required.

## Operation table

| Opcode | Operation | Result |
|---|---|---|
| 000 | ADD | A + B |
| 001 | SUB | A - B |
| 010 | AND | A & B |
| 011 | OR | A OR B |
| 100 | XOR | A XOR B |
| 101 | NOT | bitwise NOT A |
| 110 | SHL | A shifted left by one |
| 111 | SHR | A shifted right by one (logical) |

All results are truncated to 8 bits; NOT and shifts ignore B.

## Status flags

- **Zero (Z):** result equals zero.
- **Negative (N):** result bit 7 (two's-complement sign bit).
- **Carry (C):** unsigned addition carry-out; unsigned subtraction borrow (A < B); shifted-out bit for shifts; zero for other logic operations. This borrow convention must be noted when integrating into a CPU.
- **Overflow (V):** signed two's-complement arithmetic result outside −128 to +127 for addition/subtraction; zero otherwise.

## Functional flow

```mermaid
flowchart TD
    A[Read A, B and opcode] --> B[Decode opcode]
    B --> C[Evaluate selected operation]
    C --> D[Truncate result to eight bits]
    D --> E[Generate status flags]
    E --> F[Drive combinational outputs]
```

## Repository contents

- [rtl/alu.v](rtl/alu.v): synthesizable combinational RTL.
- [tb/alu_tb.v](tb/alu_tb.v): exhaustive self-checking testbench (8 × 256 × 256 = 524,288 checks).
- [tb/waveform_tb.v](tb/waveform_tb.v): directed waveform generation.
- [docs/expected-results.csv](docs/expected-results.csv): calculated reference vectors, not a simulator log.
- [docs/alu-block-diagram.svg](docs/alu-block-diagram.svg): conceptual datapath diagram.

## Run the simulation

Install Icarus Verilog and GTKWave, then from the repository root run:

```sh
iverilog -g2012 -s alu_tb -o alu_test.vvp rtl/alu.v tb/alu_tb.v
vvp alu_test.vvp
```

If all checks succeed, the testbench prints `PASS: 524288 exhaustive ALU checks`. Any mismatch stops the test. This is the expected successful message, not an executed result.

To produce a VCD waveform:

```sh
iverilog -g2012 -s waveform_tb -o alu_wave.vvp rtl/alu.v tb/waveform_tb.v
vvp alu_wave.vvp
gtkwave alu.vcd
```

Alternatively, use an online Verilog simulator by copying the RTL and one testbench into the corresponding design and testbench editors.

## Sample expected outputs

| Operation | A (hex) | B (hex) | Result (hex) | Z | N | C | V |
|---|---|---|---|---|---|---|---|
| ADD | 0F | 0A | 19 | 0 | 0 | 0 | 0 |
| ADD | FF | 01 | 00 | 1 | 0 | 1 | 0 |
| ADD | 7F | 01 | 80 | 0 | 1 | 0 | 1 |
| SUB | 05 | 0A | FB | 0 | 1 | 1 | 0 |
| AND | A5 | 3C | 24 | 0 | 0 | 0 | 0 |
| OR | A5 | 3C | BD | 0 | 1 | 0 | 0 |
| XOR | A5 | 3C | 99 | 0 | 1 | 0 | 0 |
| NOT | A5 | 3C | 5A | 0 | 0 | 0 | 0 |
| SHL | A5 | 3C | 4A | 0 | 0 | 1 | 0 |
| SHR | A5 | 3C | 52 | 0 | 0 | 1 | 0 |

## Current status

RTL, testbenches and reference vectors are prepared. No Verilog simulator was available in the preparation environment, so the RTL has not yet been compiled, simulated or synthesized. No waveform screenshot or hardware result is claimed.

## Learning outcomes and applications

Combinational logic, Verilog RTL, multiplexing, binary arithmetic, two's-complement representation, flags, self-checking testbenches, CPU datapaths and FPGA design fundamentals.

## Future enhancements

Parameterizable word width, additional comparisons, arithmetic right shifts, FPGA synthesis and utilization/timing analysis, and integration into a simple processor datapath.
