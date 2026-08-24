# Day 30 — 4-Bit Comparator Using Verilog HDL

## Introduction

A 4-Bit Comparator is a combinational logic circuit used to compare two 4-bit binary numbers.

It determines whether:

A > B
A < B
A = B

## Inputs and Outputs

Inputs:
- A[3:0]
- B[3:0]

Outputs:
- GT_OUT → A > B
- LT_OUT → A < B
- EQ_OUT → A = B

## Comparison Operation

The comparison starts from the Most Significant Bit (MSB).

A[3] is compared with B[3].

If they are equal, the next bits are compared.

The comparison continues from MSB to LSB until a difference is found.

## Comparison Priority

A3/B3 → A2/B2 → A1/B1 → A0/B0

The most significant different bit determines the result.

## Comparator Logic

A = B:

EQ_OUT = 1

A > B:

GT_OUT = 1

A < B:

LT_OUT = 1

Only one comparison output is HIGH for a valid input combination.

## Comparator Equations

EQ_OUT = (A3 XNOR B3)
       · (A2 XNOR B2)
       · (A1 XNOR B1)
       · (A0 XNOR B0)

GT_OUT and LT_OUT are determined by comparing the bits from MSB to LSB.

## Verilog Design

The 4-Bit Comparator was implemented using Verilog HDL and combinational if-else logic.

The design produces three outputs:

- EQ_OUT
- GT_OUT
- LT_OUT

## Testbench

A Verilog testbench was created to verify the comparator using different combinations of 4-bit inputs.

The testbench verifies:

- A = B
- A > B
- A < B

## Verification

The design was simulated using Xilinx Vivado.

The following signals were observed:

- A
- B
- EQ_OUT
- GT_OUT
- LT_OUT

## Waveform

The simulation waveform was analyzed to verify the comparison results for different input combinations.

The waveform confirms that the comparator correctly identifies whether A is greater than, less than, or equal to B.

## Schematic

The RTL schematic was generated using Xilinx Vivado to verify the hardware implementation of the 4-Bit Comparator.

## Gate-Level Schematic

The gate-level schematic shows the synthesized combinational logic used to generate the three comparison outputs.

## Tools Used

- Verilog HDL
- Xilinx Vivado
- VS Code

## Learning Outcomes

Through this project, I learned:

- 4-Bit Comparator
- Binary number comparison
- MSB-to-LSB comparison
- Greater-than logic
- Less-than logic
- Equality logic
- Verilog if-else statements
- Combinational logic design
- Testbench development
- Simulation and waveform analysis
- RTL and gate-level schematic analysis

## 100 Days of RTL Design

Day 30 completed — 4-Bit Comparator using Verilog HDL.
