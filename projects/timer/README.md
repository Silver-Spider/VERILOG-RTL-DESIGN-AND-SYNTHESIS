# 4-bit Timer Module

The timer counts enabled rising clock edges. From reset it advances from 0 through 15. On the edge that takes count from 14 to 15, it asserts `done`. The terminal value and completion flag then hold until reset.

| Port | Direction | Function |
| --- | --- | --- |
| `clk` | In | Rising-edge clock |
| `rst` | In | Asynchronous, active-high reset of count and done |
| `en` | In | Increment enable while done is low |
| `count[3:0]` | Out | Current count, saturated at 15 |
| `done` | Out | Sticky completion flag |

```mermaid
flowchart LR
    R["Reset count=0, done=0"] --> W["Wait or increment"]
    W -->|"en low"| W
    W -->|"en high and count below 14"| W
    W -->|"en high and count=14"| D["count=15, done=1"]
    D -->|"Reset"| R
```

The original testbench enables counting, pauses, resumes through completion, resets, and restarts. The independent test checks reset without a clock edge, pause/resume, the exact terminal transition, persistence with enable high and low, and restart. The RTL counts edges and defines no fixed wall-clock interval.

[RTL](rtl/design.v) · [Original testbench](testbench/design_tb.v) · [Independent self-check](testbench/check_tb.sv)

## Original functional waveform

[![Original SimVision traces for timer](images/functional-waveform.png)](images/functional-waveform.png)

## Technology mapping and timing

A 10 ns clock `CLK` is bound to `clk`. The SDC sets 1 ns external input delay on `rst` and `en` and 1 ns external output delay on all outputs. The baseline omits the input SDC. Both archived runs target Nangate 45 nm typical.

| Run | Cells | Cell area | Estimated total power (nW) | Reported slack (ps) | Evidence |
| --- | ---: | ---: | ---: | ---: | --- |
| Baseline | 14 | 43.624 | 4003.531 | — | [Timing](results/without_constraints/timing.rpt) · [Netlist](results/without_constraints/timer_netlist.v) |
| With SDC | 16 | 45.220 | 10385.733 | 8788 | [Timing](results/with_constraints/timing.rpt) · [Netlist](results/with_constraints/timer_netlist.v) |

**Baseline mapped schematic**

[![Mapped schematic without input SDC](images/schematic-unconstrained.png)](images/schematic-unconstrained.png)

**Mapped schematic with SDC**

[![Mapped schematic with input SDC](images/schematic-constrained.png)](images/schematic-constrained.png)

[Original report capture](images/report-capture.png) · [Input SDC](constraints/my_constraints.sdc) · [Synthesis Tcl](synthesis/rc_script.tcl) · [Comparison and timing interpretation](../../RESULTS.md) · [Reproduction](../../REPRODUCIBILITY.md)
