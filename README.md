# 🔄 4-Client Round-Robin Arbiter

A **Verilog HDL round-robin arbiter** that lets four clients share a resource. It grants access to the first active requester in circular priority order and starts the next search immediately after the granted client.

## 📖 Project Overview

The design splits arbitration into a pointer register, priority logic, and grant logic. The two-bit pointer identifies which client to check first. A grant advances the pointer to the position after the winner. With no active requests, the grant vector is zero and the pointer holds.

## ✨ Features

- Four request inputs and a one-hot-or-zero grant output
- Circular priority search with wraparound from client 3 to client 0
- Active-high asynchronous reset for the priority pointer
- Self-checking Verilog testbench with directed and random request patterns

## 🛠️ Tools & Technologies

- **HDL** — Verilog
- **Tool** — AMD Xilinx Vivado 2025.1
- **FPGA part** — Artix-7 `xc7a35tcpg236-1`
- **Design top** — `rr_arbiter`
- **Simulation top** — `tb_rr_arbiter`

## 📁 Project Structure

| Path | Purpose |
|---|---|
| `Round_Robin.xpr` | Vivado project file |
| `Round_Robin.srcs/sources_1/new/rr_arbiter.v` | Top-level arbiter |
| `Round_Robin.srcs/sources_1/new/pointer_reg.v` | Priority pointer register |
| `Round_Robin.srcs/sources_1/new/priority_logic.v` | Circular request selection |
| `Round_Robin.srcs/sources_1/new/grant_logic.v` | One-hot grant decoding |
| `Round_Robin.srcs/sim_1/new/tb_rr_arbiter.v` | Behavioral simulation testbench |
| `BD Architecture.png`, `RTL Schematic.png`, `Waveforms.png` | Project figures |

## ⚙️ Inputs and Outputs

| Signal | Direction | Width | Function |
|---|---|---:|---|
| `clk` | Input | 1 | Updates the pointer on its rising edge |
| `rst` | Input | 1 | Asynchronously resets the pointer to client 0 |
| `req` | Input | 4 | Request bits for clients 3 through 0 |
| `grant` | Output | 4 | Combinational grant vector with one bit per client |

## ⚡ Working Principle

| Pointer | Request search order |
|---:|---|
| 0 | 0 → 1 → 2 → 3 |
| 1 | 1 → 2 → 3 → 0 |
| 2 | 2 → 3 → 0 → 1 |
| 3 | 3 → 0 → 1 → 2 |

For example, with pointer `2` and `req = 4'b1001`, client 3 wins because it appears before client 0 in the search order. The arbiter asserts `grant = 4'b1000`, and the pointer wraps to 0 on the next rising edge.

![Round-robin arbiter architecture](BD%20Architecture.png)

## 🧪 Verification

1. Open `Round_Robin.xpr` in Vivado 2025.1.
2. Select **Run Simulation → Run Behavioral Simulation** and run until the testbench finishes.
3. Inspect `clk`, `rst`, `req`, `grant`, and the internal `DUT.pointer` signal.

| Request pattern | Expected behavior |
|---|---|
| `0001`, `0010`, `0100`, `1000` | Grant goes to the sole active client. |
| `1111` | Grants rotate among all four clients in circular order. |
| `1010` and `0101` | Grants alternate between the two active clients in each pattern. |
| `0000` | Grant returns to zero and the pointer holds. |

The testbench is self-checking: it compares `grant` with a reference model for the directed patterns above, 500 random request patterns and a reset during operation. It prints `TEST PASSED` or lists each failure. Use **Run All**, because the test is longer than Vivado's default 1000 ns.

## 📈 Results

**Behavioral simulation**

![Vivado simulation waveforms](Waveforms.png)

**RTL schematic**

![Vivado RTL schematic](RTL%20Schematic.png)

## 👩‍💻 Author

**Kanvi Shah**  
Electronics & Communication Engineering Student

