# GHOST-SEC CPU v1.5 — Dynamic Path-Shifting Security Processor

**GHOST-SEC CPU** is a custom, lightweight 8-bit microprocessor IP core designed from scratch to resist **Side-Channel Attacks (SCA)** and Differential Power Analysis (DPA).

## Core Innovation
Conventional processors execute instructions through fixed hardware paths, creating predictable power consumption signatures that attackers can exploit to extract secret keys. 

**GHOST-SEC CPU** integrates an internal **8-bit Chaos Engine (LFSR)** directly into its execution pipeline. On every clock cycle, the processor dynamically alternates between parallel **Shadow Datapaths**, scrambling its electromagnetic and power footprint in real time.

## Custom Instruction Set Architecture (ISA)
The v1.5 core features a custom 8-bit instruction format (`[7:6] Opcode` | `[5:0] Operand`):

| Opcode | Instruction | Description |
| :--- | :--- | :--- |
| `00` | `LOAD <val>` | Loads a 6-bit immediate value into the accumulator register. |
| `01` | `ADD <val>` | Adds a 6-bit value to the accumulator register. |
| `10` | `GHOST-ENC` | Encrypts the accumulator using a randomly selected Shadow Path. |
| `11` | `OUT` | Outputs the processed data to the external bus. |

## Quick Simulation
1. Open [EDA Playground](https://edaplayground.com).
2. Paste `ghost_sec_cpu_v15.v` into the Design pane and `testbench.v` into the Testbench pane.
3. Select **Icarus Verilog** and click **Run** to observe real-time shadow path switching.

## Commercial Licensing & Enterprise (GHOST-SEC Pro)
This repository contains the open-source **v1.5 Lite** educational and evaluation core. 
For commercial silicon integration, **32-bit / 64-bit architectures**, **16-path hardware obfuscation**, or **AXI4 / RISC-V bus interfaces**, please reach out via GitHub Issues or contact the author for a commercial IP license.
# GHOST-SEC-Core
GHOST-SEC-Core
