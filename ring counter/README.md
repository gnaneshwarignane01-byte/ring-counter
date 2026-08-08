# 4-Bit Ring Counter Using Verilog

## About

This project implements a **4-bit Ring Counter** using Verilog HDL.

A ring counter is a type of shift register in which the output of the last flip-flop is connected back to the input of the first flip-flop.

Only one bit is HIGH at a time, and this HIGH bit continuously rotates through the register.

## Working

The counter follows this sequence:

```text
0001 → 0010 → 0100 → 1000 → 0001
```

Each rising edge of the clock shifts the `1` to the next position.

## Inputs

* `clk` – Clock signal
* `reset` – Active-high reset

## Output

* `q[3:0]` – 4-bit ring counter output

## Project Files

```text
4-bit-ring-counter/
│
├── ring_counter_4bit.v
├── ring_counter_4bit_tb.v
└── README.md
```

## Counter Sequence

| Clock | Output |
| ----: | :----: |
| Reset |  0001  |
|     1 |  0010  |
|     2 |  0100  |
|     3 |  1000  |
|     4 |  0001  |
|     5 |  0010  |

The sequence repeats continuously.

## Simulation Output

```text
Time=0  | Reset=1 | Q=0001
Time=10 | Reset=0 | Q=0010
Time=20 | Reset=0 | Q=0100
Time=30 | Reset=0 | Q=1000
Time=40 | Reset=0 | Q=0001
Time=50 | Reset=0 | Q=0010
Time=60 | Reset=1 | Q=0001
```

## Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* ModelSim
* Vivado

## Applications

Ring counters are commonly used in:

* Sequence generation
* Timing circuits
* Control circuits
* LED chasers
* Digital systems
* FPGA projects

## Learning Outcome

This project demonstrates:

* Shift register operation
* Sequential logic design
* Clock-based data shifting
* Feedback in digital circuits
* Verilog RTL coding
* Testbench verification

