# Digital VLSI | RTL Design, Verification & Logic Synthesis

Four 4-bit Verilog designs taken from RTL through functional simulation and standard-cell mapping. The portfolio pairs original SimVision captures with RTL, testbenches, input SDC, mapped netlists and synthesis reports from runs with and without explicit timing constraints.

**Verilog HDL** · **Cadence Encounter RTL Compiler v12.10** · **Nangate 45 nm typical** · **SDC**

[Comparative synthesis results](RESULTS.md) · [Reproduce the flow](REPRODUCIBILITY.md) · [Validation and evidence gaps](docs/validation.md)

## Projects

| Design | Logic | Function | Primary evidence |
| --- | --- | --- | --- |
| [4-bit ALU](projects/alu/README.md) | Combinational | Eight arithmetic, logic and shift operations with carry/borrow and zero flags | [RTL](projects/alu/rtl/design.v) · [Reports](projects/alu/results) |
| [4-bit barrel shifter](projects/barrel-shifter/README.md) | Combinational | Circular right rotation by 0–3 bits | [RTL](projects/barrel-shifter/rtl/design.v) · [Reports](projects/barrel-shifter/results) |
| [4-bit Johnson counter](projects/johnson-counter/README.md) | Sequential | Inverted feedback creates an eight-state cycle | [RTL](projects/johnson-counter/rtl/design.v) · [Reports](projects/johnson-counter/results) |
| [4-bit timer](projects/timer/README.md) | Sequential | Counts enabled edges, stops at 15 and holds completion until reset | [RTL](projects/timer/rtl/design.v) · [Reports](projects/timer/results) |

## Design flow

```mermaid
flowchart LR
    SPEC["Functional specification"] --> RTL["Verilog RTL"]
    RTL --> TB["Testbench"] --> SIM["NC-Verilog simulation"] --> W["SimVision waveforms"]
    RTL --> ELAB["RTL Compiler elaboration"]
    ELAB --> BASE["Baseline without input SDC"] --> MAP["Nangate 45 nm mapping"]
    ELAB --> SDC["10 ns clock and I/O delays"] --> MAP
    MAP --> OUT["Reports, mapped Verilog and SDC"]
```

### Original waveforms and mapped schematics

| Design | Functional waveform | SDC-constrained schematic |
| --- | --- | --- |
| [ALU](projects/alu/README.md) | [![ALU SimVision trace](projects/alu/images/functional-waveform.png)](projects/alu/images/functional-waveform.png) | [![ALU mapping](projects/alu/images/schematic-constrained.png)](projects/alu/images/schematic-constrained.png) |
| [Barrel shifter](projects/barrel-shifter/README.md) | [![Shifter SimVision trace](projects/barrel-shifter/images/functional-waveform.png)](projects/barrel-shifter/images/functional-waveform.png) | [![Shifter mapping](projects/barrel-shifter/images/schematic-constrained.png)](projects/barrel-shifter/images/schematic-constrained.png) |
| [Johnson counter](projects/johnson-counter/README.md) | [![Johnson counter SimVision trace](projects/johnson-counter/images/functional-waveform.png)](projects/johnson-counter/images/functional-waveform.png) | [![Johnson counter mapping](projects/johnson-counter/images/schematic-constrained.png)](projects/johnson-counter/images/schematic-constrained.png) |
| [Timer](projects/timer/README.md) | [![Timer SimVision trace](projects/timer/images/functional-waveform.png)](projects/timer/images/functional-waveform.png) | [![Timer mapping](projects/timer/images/schematic-constrained.png)](projects/timer/images/schematic-constrained.png) |

## Synthesis comparison

| Design | Cells, baseline → SDC | Summed cell area, baseline → SDC | Estimated power, baseline → SDC (nW) | SDC slack (ps) |
| --- | --- | --- | --- | ---: |
| ALU | 79 → 78 | 84.056 → 84.322 | 12,710.929 → 21,135.958 | +7,605 |
| Barrel shifter | 8 → 8 | 14.896 → 14.896 | 1,852.470 → 3,023.471 | +7,860 |
| Johnson counter | 5 → 5 | 21.812 → 21.812 | 1,437.762 → 4,504.698 | +8,897 |
| Timer | 14 → 16 | 43.624 → 45.220 | 4,003.531 → 10,385.733 | +8,788 |

The constrained runs use a 10 ns real or virtual clock. Slack applies to the reported path, and power figures are pre-layout estimates. [Timing endpoints, power breakdown and comparison limits](RESULTS.md)

## Verification and scope

Original Cadence testbenches are preserved. Independent Icarus Verilog checks cover all 2,048 binary ALU operand/opcode combinations, all 64 shifter cases, two full Johnson counter cycles, and the timer's pause, completion and reset behavior. [Reproduction commands](REPRODUCIBILITY.md)

The scope ends at front-end synthesis. Formal equivalence, physical implementation and extracted timing are future extensions. [Attribution and license status](docs/attribution.md)
