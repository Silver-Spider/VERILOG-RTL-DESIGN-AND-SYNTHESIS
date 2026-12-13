# Synthesis results

Historical Cadence Encounter RTL Compiler v12.10-s012_1 reports, Nangate Open Cell Library revision 1.0, typical corner. Cell area uses the unrounded sum from `gates.rpt` in library area units. This excludes estimated wire area and says nothing about floorplan dimensions. Power is a pre-layout estimate. The scripts do not load switching-activity files, and the archives do not establish matching activity assumptions across modes.

| Design | Mode | Cells (comb. + seq.) | Cell area | Leakage (nW) | Dynamic (nW) | Total (nW) |
| --- | --- | --- | ---: | ---: | ---: | ---: |
| [4-bit Arithmetic Logic Unit](projects/alu/results/without_constraints) | Baseline | 79 (79 + 0) | 84.056 | 2036.189 | 10674.740 | 12710.929 |
| [4-bit Arithmetic Logic Unit](projects/alu/results/with_constraints) | With SDC | 78 (78 + 0) | 84.322 | 2021.524 | 19114.434 | 21135.958 |
| [4-bit Circular Barrel Shifter](projects/barrel-shifter/results/without_constraints) | Baseline | 8 (8 + 0) | 14.896 | 287.425 | 1565.046 | 1852.470 |
| [4-bit Circular Barrel Shifter](projects/barrel-shifter/results/with_constraints) | With SDC | 8 (8 + 0) | 14.896 | 287.480 | 2735.991 | 3023.471 |
| [4-bit Johnson Counter](projects/johnson-counter/results/without_constraints) | Baseline | 5 (1 + 4) | 21.812 | 369.109 | 1068.653 | 1437.762 |
| [4-bit Johnson Counter](projects/johnson-counter/results/with_constraints) | With SDC | 5 (1 + 4) | 21.812 | 369.269 | 4135.430 | 4504.698 |
| [4-bit Timer Module](projects/timer/results/without_constraints) | Baseline | 14 (9 + 5) | 43.624 | 752.797 | 3250.734 | 4003.531 |
| [4-bit Timer Module](projects/timer/results/with_constraints) | With SDC | 16 (11 + 5) | 45.220 | 825.533 | 9560.200 | 10385.733 |

## Reported timing paths

Under SDC, both combinational designs use a virtual 10 ns clock and both sequential designs declare a 10 ns pin clock. All four use 1 ns input and output delay as applicable. The 10,000 ps capture reference and final reported arrival are taken from the tool output. Depending on the path, the latter includes I/O timing budget or destination setup time.

| Design | Mode | Reported path | Final arrival (ps) | Capture reference (ps) | Slack (ps) | Lint total |
| --- | --- | --- | ---: | ---: | ---: | ---: |
| [4-bit Arithmetic Logic Unit](projects/alu/results/without_constraints) | Baseline | `B[0]` → `Zero` | 567 | — | — | Not archived |
| [4-bit Arithmetic Logic Unit](projects/alu/results/with_constraints) | With SDC | `A[1]` → `Zero` | 2395 | 10,000 | 7605 | 17 |
| [4-bit Circular Barrel Shifter](projects/barrel-shifter/results/without_constraints) | Baseline | `SEL[0]` → `Y[0]` | 140 | — | — | 20 |
| [4-bit Circular Barrel Shifter](projects/barrel-shifter/results/with_constraints) | With SDC | `SEL[0]` → `Y[0]` | 2140 | 10,000 | 7860 | 10 |
| [4-bit Johnson Counter](projects/johnson-counter/results/without_constraints) | Baseline | `Q_reg[0]/CK` → `Q_reg[1]/D` | 144 | — | — | 16 |
| [4-bit Johnson Counter](projects/johnson-counter/results/with_constraints) | With SDC | `Q_reg[0]/CK` → `Q[0]` | 1103 | 10,000 | 8897 | 5 |
| [4-bit Timer Module](projects/timer/results/without_constraints) | Baseline | `count_reg[0]/CK` → `count_reg[3]/D` | 384 | — | — | 21 |
| [4-bit Timer Module](projects/timer/results/with_constraints) | With SDC | `en` → `done_reg/D` | 1212 | 10,000 | 8788 | 7 |

The baseline timing reports label the paths `UNCONSTRAINED` and supply no slack or capture requirement. The ALU, Johnson counter and timer change reported paths across modes. The shifter reports the same `SEL[0]` to `Y[0]` path, with 140 ps of in-design propagation in both runs after separating the external delays. The constrained ALU path has 395 ps from the reported input port to output port. The constrained Johnson path has 103 ps from register clock pin to output. The timer's constrained path ends at the done register and includes its setup check.

The positive slack values apply to the paths shown. The lint totals include issues such as unspecified external drivers or output loads. They are not counts of failing setup paths. The archive does not establish hold sign-off or full constraint coverage.

## Mapping changes

| Design | Cell count change | Cell area change |
| --- | ---: | ---: |
| [4-bit Arithmetic Logic Unit](projects/alu/README.md) | -1.27% | +0.32% |
| [4-bit Circular Barrel Shifter](projects/barrel-shifter/README.md) | +0.00% | +0.00% |
| [4-bit Johnson Counter](projects/johnson-counter/README.md) | +0.00% | +0.00% |
| [4-bit Timer Module](projects/timer/README.md) | +14.29% | +3.66% |

Changes are relative to each design's own baseline. The ALU maps to one fewer cell while its summed cell area rises slightly. The shifter and Johnson counter retain their cell counts and areas. The timer maps to two additional combinational cells. The reported total power is higher in every constrained run. Unverified activity settings prevent assigning that difference to cell selection alone.
