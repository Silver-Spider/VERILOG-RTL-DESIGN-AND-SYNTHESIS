# 4-bit Circular Barrel Shifter

A two-bit selector chooses a right rotation of a four-bit word. Bits shifted out of the low end re-enter at the high end.

| Port | Direction | Function |
| --- | --- | --- |
| `A[3:0]` | In | Word to rotate |
| `SEL[1:0]` | In | Number of positions |
| `Y[3:0]` | Out | Rotated word |

| SEL | Positions | Y for A=1011 |
| --- | ---: | --- |
| 00 | 0 | 1011 |
| 01 | 1 | 1101 |
| 10 | 2 | 1110 |
| 11 | 3 | 0111 |

```mermaid
flowchart LR
    A["A[3:0]"] --> M["Select one of four wired permutations"]
    S["SEL[1:0]"] --> M
    M --> Y["Y[3:0]"]
```

The original stimulus exercises every select value for 1011 and 1100. The independent self-check covers all 64 binary input/selector pairs. The gate report lists eight `MUX2_X1` cells in each run.

[RTL](rtl/design.v) · [Original testbench](testbench/design_tb.v) · [Independent self-check](testbench/check_tb.sv)

## Original functional waveform

[![Original SimVision traces for barrel_shifter](images/functional-waveform.png)](images/functional-waveform.png)

## Technology mapping and timing

A 10 ns virtual clock `VCLK` provides a common reference for 1 ns input and output delays. The baseline omits the input SDC. Both archived runs target Nangate 45 nm typical.

| Run | Cells | Cell area | Estimated total power (nW) | Reported slack (ps) | Evidence |
| --- | ---: | ---: | ---: | ---: | --- |
| Baseline | 8 | 14.896 | 1852.470 | — | [Timing](results/without_constraints/timing.rpt) · [Netlist](results/without_constraints/barrel_shifter_netlist.v) |
| With SDC | 8 | 14.896 | 3023.471 | 7860 | [Timing](results/with_constraints/timing.rpt) · [Netlist](results/with_constraints/barrel_shifter_netlist.v) |

**Baseline mapped schematic**

[![Mapped schematic without input SDC](images/schematic-unconstrained.png)](images/schematic-unconstrained.png)

**Mapped schematic with SDC**

[![Mapped schematic with input SDC](images/schematic-constrained.png)](images/schematic-constrained.png)

[Original report capture](images/report-capture.png) · [Input SDC](constraints/my_constraints.sdc) · [Synthesis Tcl](synthesis/rc_script.tcl) · [Comparison and timing interpretation](../../RESULTS.md) · [Reproduction](../../REPRODUCIBILITY.md)
