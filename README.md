# RISC CPU in Verilog

A small RISC processor built step by step in Verilog, with a test for each module.

## Modules

| Folder | Module | What it does |
|---|---|---|
| 01_half_adder | `half_adder` | Adds two bits |
| 02_full_adder | `full_adder` | Adds two bits and a carry-in |
| 03_adder4 | `adder_4bit` | Adds two 4-bit numbers |
| 04_mux2 | `mux2x1` | Chooses one of two inputs |
| 05_dff | `Dflipflop_5` | Stores one bit on each clock edge |
| 06_counter | `counter_4bit_6` | 4-bit counter that wraps from 15 to 0 |
| 07_register | `register_4bit_7` | 4-bit register with load and hold |
| 08_alu | `alu_8` | Add, subtract, AND, OR on 4-bit values |

## How to test

In each folder, compile the design and its testbench, then run:

```
iverilog -o sim.out <design>.v <testbench>.v
vvp sim.out
```

Each testbench prints `all test passed` when every check succeeds.

## Tools

- Icarus Verilog (`iverilog`, `vvp`)
- GTKWave (optional, for viewing waveforms)
