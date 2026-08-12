# 4-Bit Queue (FIFO) using Verilog

## Overview

This project implements a 4-bit Queue using Verilog HDL.

A Queue follows the FIFO principle:

First In, First Out

The first data item inserted into the queue is the first item removed.

## Features

- 4-bit data width
- 8 storage locations
- Enqueue operation
- Dequeue operation
- Full flag
- Empty flag
- Synchronous reset
- Clock-based operation

## Inputs

| Input | Size | Description |
|-------|------|-------------|
| clk | 1-bit | Clock signal |
| reset | 1-bit | Resets the queue |
| enqueue | 1-bit | Adds data to the queue |
| dequeue | 1-bit | Removes data from the queue |
| data_in | 4-bit | Data to be inserted |

## Outputs

| Output | Size | Description |
|--------|------|-------------|
| data_out | 4-bit | Data removed from the queue |
| full | 1-bit | HIGH when queue is full |
| empty | 1-bit | HIGH when queue is empty |

## Queue Size

The queue contains 8 locations.

Each location stores 4 bits.

Therefore:

    Queue Size = 8 × 4 bits

## Working Principle

### Enqueue

When:

    enqueue = 1

the input data is inserted at the rear of the queue.

### Dequeue

When:

    dequeue = 1

the data at the front of the queue is removed and appears at data_out.

## Example

Enqueue sequence:

    5 → 9 → 3

Queue:

    Front → 5 → 9 → 3 ← Rear

When DEQUEUE is performed:

    data_out = 5

The next DEQUEUE gives:

    data_out = 9

This demonstrates the FIFO principle.

## Files

- `queue.v` - Main Verilog design
- `queue_tb.v` - Testbench
- `output.txt` - Simulation output
- `README.md` - Project documentation

## Tools Used

- Verilog HDL
- Icarus Verilog
- Xilinx Vivado
- ModelSim

## How to Run

### Compile

```bash
iverilog -o queue queue.v queue_tb.v