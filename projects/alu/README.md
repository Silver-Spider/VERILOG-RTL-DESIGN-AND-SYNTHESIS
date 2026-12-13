# 4-bit Arithmetic Logic Unit

The combinational ALU operates on two 4-bit unsigned operands. Its operation selector drives arithmetic and logic and the result feeds a zero comparator.

| Port | Direction | Function |
| --- | --- | --- |
| `A[3:0]`, `B[3:0]` | In | Operands |
| `SEL[2:0]` | In | Opcode |
| `Y[3:0]` | Out | Four-bit result |
| `Carry` | Out | Addition carry or subtraction borrow |
| `Zero` | Out | High when Y is zero |

| SEL | Y | Carry |
| --- | --- | --- |
| 000 | A + B, modulo 16 | High for a sum above 15 |
| 001 | A − B, modulo 16 | High when unsigned A < B |
| 010 | A AND B | 0 |
| 011 | A OR B | 0 |
| 100 | A XOR B | 0 |
| 101 | Bitwise NOT A | 0 |
| 110 | A shifted left one bit, zero filled | 0 |
| 111 | A shifted right one bit, zero filled | 0 |

```mermaid
flowchart LR
    A["A, B and SEL"] --> F["Combinational case selection"]
    F --> Y["Y[3:0]"]
    F --> C["Carry or borrow"]
    Y --> Z["Y equals zero"]
```

The original testbench applies all eight opcodes with A=10 and B=3, then exercises 15+1, 3−5, and 5−5. The waveform shows Y wrapping to 0 for 15+1, and Y=14 with Carry high for 3−5. The separate self-check checks all 2,048 binary operand/opcode combinations. The shifts discard the displaced bit.

[RTL](rtl/design.v) · [Original testbench](testbench/design_tb.v) · [Independent self-check](testbench/check_tb.sv)

## Original functional waveform

[![Original SimVision traces for alu](images/functional-waveform.png)](images/functional-waveform.png)

## Technology mapping and timing

A 10 ns virtual clock `VCLK` provides a common reference for 1 ns input and output delays. The baseline omits the input SDC. Both archived runs target Nangate 45 nm typical.

| Run | Cells | Cell area | Estimated total power (nW) | Reported slack (ps) | Evidence |
| --- | ---: | ---: | ---: | ---: | --- |
| Baseline | 79 | 84.056 | 12710.929 | — | [Timing](results/without_constraints/timing.rpt) · [Netlist](results/without_constraints/alu_netlist.v) |
| With SDC | 78 | 84.322 | 21135.958 | 7605 | [Timing](results/with_constraints/timing.rpt) · [Netlist](results/with_constraints/alu_netlist.v) |

**Baseline mapped schematic**

[![Mapped schematic without input SDC](images/schematic-unconstrained.png)](images/schematic-unconstrained.png)

**Mapped schematic with SDC**

[![Mapped schematic with input SDC](images/schematic-constrained.png)](images/schematic-constrained.png)

[Original report capture](images/report-capture.png) · [Input SDC](constraints/my_constraints.sdc) · [Synthesis Tcl](synthesis/rc_script.tcl) · [Comparison and timing interpretation](../../RESULTS.md) · [Reproduction](../../REPRODUCIBILITY.md)
