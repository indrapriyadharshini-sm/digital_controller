# digital_controller
Digital controller in Verilog with truth table, testbench, simulation results and waveform. Output is high only when enabled, not in reset, and both inputs are 1
# Digital Controller (Verilog)

A small combinational controller written in Verilog, with a testbench.

## Logic

The output is 1 only when `reset = 0`, `enable = 1`, `a = 1` and `b = 1`.

| reset | enable | a | b | output |
|:-:|:-:|:-:|:-:|:-:|
| 0 | 1 | 1 | 1 | 1 |
| all other combinations |||| 0 |

## Files

| File | Purpose |
|---|---|
| `design.v` | Controller circuit |
| `testbench.v` | Test code |
| `practice-data.csv` | Sample truth table (synthetic) |
| `simulation_log.txt` | Test results |
| `digital_controller_tb.vcd` | Waveform file |

## How to Run

```bash
iverilog -o sim design.v testbench.v
vvp sim
```

## Results

All 16 input combinations passed with 0 errors.

## Tool

Icarus Verilog 12.0

## Limitations

Tested in simulation only, not on hardware.
