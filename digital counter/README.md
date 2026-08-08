# Verilog Digital Counter

## Overview

This project implements a **4-bit synchronous digital up counter** using Verilog HDL.

The counter increments by 1 on every rising edge of the clock. When the counter reaches `15`, the next clock cycle causes it to roll over to `0`.

## Features

* 4-bit digital counter
* Synchronous operation
* Active-high reset
* Counts from 0 to 15
* Automatically rolls over from 15 to 0
* Includes a Verilog testbench
* Simulation waveform can be viewed using GTKWave

## Project Structure

```text
verilog-digital-counter/
│
├── README.md
├── src/
│   └── digital_counter.v
├── testbench/
│   └── digital_counter_tb.v
└── simulation/
    └── simulation_commands.txt
```

## Working Principle

The counter uses a clock signal to control its operation.

* When `reset = 1`, the counter is reset to `0`.
* When `reset = 0`, the counter increments on every positive edge of `clk`.
* Since the counter is 4 bits wide, it can represent values from `0` to `15`.
* After `15`, the counter automatically returns to `0`.

### Counter Sequence

```text
0000 → 0001 → 0010 → 0011 → ... → 1110 → 1111 → 0000
  0      1      2      3              14     15      0
```

## Verilog Module

The module has three inputs/outputs:

| Signal  | Direction |  Width | Description           |
| ------- | --------- | -----: | --------------------- |
| `clk`   | Input     |  1 bit | Clock signal          |
| `reset` | Input     |  1 bit | Active-high reset     |
| `count` | Output    | 4 bits | Current counter value |

## Simulation

### Requirements

You can simulate this project using:

* Icarus Verilog
* GTKWave

### Compile the Design

```bash
iverilog -o counter_sim src/digital_counter.v testbench/digital_counter_tb.v
```

### Run the Simulation

```bash
vvp counter_sim
```

### View the Waveform

```bash
gtkwave digital_counter.vcd
```

The waveform will show the clock, reset, and 4-bit counter output.

## Expected Result

The counter starts at `0` when reset is active.

After reset is released, the counter increments on every rising edge of the clock:

```text
0 → 1 → 2 → 3 → 4 → 5 → ... → 14 → 15 → 0 → 1 ...
```

## Applications

Digital counters are commonly used in:

* Digital clocks
* Frequency counters
* Timers
* Event counters
* Digital measurement systems
* FPGA and ASIC designs

## Author

**Your Name**

## License

This project is available for educational purposes.
