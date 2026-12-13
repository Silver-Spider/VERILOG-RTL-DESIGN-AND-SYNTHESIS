# Validation and evidence gaps

| Check | Outcome |
| --- | --- |
| RTL, testbenches and SDC | All four projects include the original files byte for byte. The independent suite runs against that RTL. |
| Combinational Icarus checks | All 2,048 binary ALU cases and 64 shifter cases passed. |
| Sequential Icarus checks | Johnson reset and two full cycles passed. Timer hold, resume, completion, done retention, reset and restart passed. |
| Synthesis comparison | Gate counts, area sums, power and selected timing paths came from the archived machine reports. |
| Screenshot review | Each project includes a reviewed waveform, two mapped schematics and a representative report capture. Cropping removes window chrome with local paths. |
| Cadence reproduction | The licensed Cadence runs are historical. The updated Tcl has not been executed in RTL Compiler in this environment. |
| Archive gaps | The ALU baseline has no standalone clock report, timing-lint report or mapped SDC file. The other seven runs include those outputs. |
| Interpretation | The selected paths do not establish hold sign-off or full constraint coverage. Switching activity was insufficiently documented for a controlled power comparison. |

The separate self-checks complement the original stimulus and captures. For additional constraints and endpoints, consult the [full comparison](../RESULTS.md).
