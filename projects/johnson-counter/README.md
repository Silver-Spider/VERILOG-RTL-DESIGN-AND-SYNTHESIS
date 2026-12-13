# 4-bit Johnson Counter

On each rising edge of `clk`, the four registers implement `{Q[2:0], ~Q[3]}`. An asynchronous, active-high `rst` sets Q to zero.

| Port | Direction | Function |
| --- | --- | --- |
| `clk` | In | Rising-edge clock |
| `rst` | In | Asynchronous reset, active high |
| `Q[3:0]` | Out | Counter state |

```mermaid
flowchart LR
    Q0["0000"] --> Q1["0001"] --> Q2["0011"] --> Q3["0111"] --> Q4["1111"]
    Q4 --> Q5["1110"] --> Q6["1100"] --> Q7["1000"] --> Q0
```

The 10 ns-period original stimulus releases reset after 10 ns and runs for another 100 ns. The waveform shows the eight-state loop reached through reset. The independent check follows two full loops and asserts reset again from a nonzero state. Recovery from arbitrary off-loop states relies on reset. The mapping uses four `DFFR_X1` cells and one `INV_X1` in both runs.

[RTL](rtl/design.v) · [Original testbench](testbench/design_tb.v) · [Independent self-check](testbench/check_tb.sv)

## Original functional waveform

[![Original SimVision traces for johnson_counter](images/functional-waveform.png)](images/functional-waveform.png)

## Technology mapping and timing

A 10 ns clock `CLK` is bound to `clk`. The SDC sets 1 ns external input delay on `rst` and 1 ns external output delay on all outputs. The baseline omits the input SDC. Both archived runs target Nangate 45 nm typical.

| Run | Cells | Cell area | Estimated total power (nW) | Reported slack (ps) | Evidence |
| --- | ---: | ---: | ---: | ---: | --- |
| Baseline | 5 | 21.812 | 1437.762 | — | [Timing](results/without_constraints/timing.rpt) · [Netlist](results/without_constraints/johnson_counter_netlist.v) |
| With SDC | 5 | 21.812 | 4504.698 | 8897 | [Timing](results/with_constraints/timing.rpt) · [Netlist](results/with_constraints/johnson_counter_netlist.v) |

**Baseline mapped schematic**

[![Mapped schematic without input SDC](images/schematic-unconstrained.png)](images/schematic-unconstrained.png)

**Mapped schematic with SDC**

[![Mapped schematic with input SDC](images/schematic-constrained.png)](images/schematic-constrained.png)

[Original report capture](images/report-capture.png) · [Input SDC](constraints/my_constraints.sdc) · [Synthesis Tcl](synthesis/rc_script.tcl) · [Comparison and timing interpretation](../../RESULTS.md) · [Reproduction](../../REPRODUCIBILITY.md)
