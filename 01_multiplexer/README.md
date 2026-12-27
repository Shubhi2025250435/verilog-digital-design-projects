
# 4:1 Multiplexer Design Using Verilog HDL

## Objective

To design and simulate a 4:1 multiplexer using Verilog
Hardware Description Language (HDL).

## Concepts Used

- Combinational logic
- Multiplexer operation
- Select lines
- Case statements
- Verilog testbench
- Functional simulation

## Design Description

A 4:1 multiplexer selects one of four input signals
based on two select lines and forwards the selected
input to a single output.

### Inputs
- a, b, c, d: Data inputs
- sel[1:0]: Two-bit select lines

### Output
- Y: Selected data output

## Files

- `4x1_mux.v` - Verilog RTL design
- `4x1_mux_tb.v` - Verilog testbench
- `simulation/` - Simulation waveform output
  (generated locally and ignored by Git)

## Truth Table

| Select Lines | Output |
|---|---|
| 00 | a |
| 01 | b |
| 10 | c |
| 11 | d |

## Simulation

Tools used:
- Icarus Verilog
- GTKWave

### Compile the design

```bash
iverilog -o mux 4x1_mux.v 4x1_mux_tb.v
```

### Run the simulation

```bash
vvp mux
```

### View the waveform

```bash
gtkwave simulation/mux.vcd
```

## Learning Outcome

- Understood the working of a 4:1 multiplexer.
- Practised writing combinational RTL code.
- Learned to write a Verilog testbench.
- Simulated and inspected digital signals using GTKWave.

## Future Improvements

- Design a 2:1 multiplexer.
- Implement a self-checking testbench.
- Compare different Verilog coding styles.
