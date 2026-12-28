# Pipelined Braun Array Multiplier

A parameterized pipelined Braun array multiplier implemented using **Verilog HDL**.

## Overview

This project implements an unsigned binary multiplier using the Braun array multiplication architecture. Pipelining is used to divide the multiplication operation into multiple sequential stages.

The multiplier accepts two N-bit inputs and produces a 2N-bit product.

## Features

- Parameterized design supporting different operand widths (`N`).
- Braun array multiplication architecture.
- Pipelined implementation.
- Active-high asynchronous reset.
- Half adders and full adders for partial-product accumulation.
- Supports consecutive input operations.

## Architecture

The multiplication process involves:

1. **Partial Product Generation:** Generates partial products using bitwise AND operations on the input operands.
2. **Partial Product Accumulation:** Uses half adders and full adders to accumulate partial products.
3. **Pipelining:** Stores intermediate sums, carries and partial products in registers across pipeline stages.
4. **Final Addition:** Combines the remaining sum and carry information to generate the final product.

## Module Interface

| Signal | Direction | Description |
|---|---|---|
| `a` | Input | N-bit first operand |
| `b` | Input | N-bit second operand |
| `clk` | Input | Clock signal |
| `reset` | Input | Active-high asynchronous reset |
| `sum` | Output | 2N-bit multiplication result |

**Parameter:** `N` — Operand width (minimum supported value: 3).

## Verification

The design was simulated using the AMD Vivado XSim simulator.

The testbench applies 4,000 input combinations, including random inputs and a maximum-value test case.

**Simulation result for N = 4:**

- Input iterations: 4,000
- Errors reported: 0
- Simulation completion time: 40,010 ns
- Status: Passed

### Acknowledgement

- **RTL Design:** Entirely designed and implemented by me.
- **Testbench:** Generated using Claude AI.
- **Simulation:** Integrated and executed using Vivado XSim.

## Simulation Results

### Waveform Overview

![Simulation Overview](simulation/simulation_overview.png)

### Waveform Close-up

![Simulation Close-up](simulation/simulation_closeup.png)

### Verification Results

![Simulation Results](simulation/simulation_results.png)

## Tools Used

- Verilog HDL
- AMD Vivado 2026.1
- XSim Simulator

## Repository Structure

```text
Pipelined-Braun-Array-Multiplier/
│
├── rtl/
│   └── pipe_braun_multi.v
│
├── testbench/
│   └── tb_pipe_braun_multi.v
│
├── simulation/
│   ├── simulation_overview.png
│   ├── simulation_closeup.png
│   └── simulation_results.png
│
└── README.md
```

## Future Improvements

- Verify additional operand widths.
- Explore different pipeline configurations.
- Compare performance with other multiplier architectures.