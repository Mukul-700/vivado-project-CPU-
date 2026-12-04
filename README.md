# 8-bit Mini CPU | Verilog & FPGA Design

![Verilog](https://img.shields.io/badge/HDL-Verilog-blue)
![Tool](https://img.shields.io/badge/Tool-Xilinx%20Vivado-orange)
![FPGA](https://img.shields.io/badge/Target-Artix--7-red)
![Status](https://img.shields.io/badge/Status-In%20Development-yellow)
![License](https://img.shields.io/badge/License-MIT-green)

## 1. Project Overview

This project focuses on designing and developing an **8-bit Mini CPU (Central Processing Unit)** from scratch using Verilog HDL and Xilinx Vivado.

The objective is to understand how a processor works at the hardware level, including instruction execution, arithmetic and logical operations, control signals, registers, memory and clock-driven operations.

Instead of programming an existing processor, this project involves designing the digital logic that makes a processor function.

The initial implementation supports basic instructions such as LOAD, ADD, SUB, XOR and HALT. The project will progressively evolve into a more structured processor architecture.

### Project Information

| Specification | Details |
|---|---|
| Project Name | 8-bit Mini CPU |
| Hardware Description Language | Verilog HDL |
| Development Environment | AMD Xilinx Vivado 2026.1 |
| FPGA Architecture | AMD Xilinx Artix-7 |
| Target FPGA Part | XC7A35TCPG236-1 |
| Design Width | 8-bit |
| Development Platform | Windows |
| Current Development Stage | Behavioral Simulation |

**Note:** The target part corresponds to the Artix-7 device used by the Basys 3 board. Physical FPGA deployment has not yet been verified.

---

## 2. Project Objectives

The main objectives are:

- Design a functional 8-bit processor using Verilog.
- Understand the internal architecture of a CPU.
- Implement arithmetic and logical operations.
- Develop an instruction execution mechanism.
- Understand clock and reset behavior.
- Design and integrate processor components.
- Verify functionality through simulation and waveforms.
- Perform synthesis and implementation in Vivado.
- Eventually deploy the design on an FPGA development board.

---

## 3. CPU Architecture

The planned complete processor architecture will contain the following components:

| Component | Description |
|---|---|
| Program Counter (PC) | Maintains the address of the next instruction. |
| Instruction Register (IR) | Holds the instruction currently being executed. |
| Arithmetic Logic Unit (ALU) | Performs arithmetic and logical operations. |
| Registers | Temporarily store data during execution. |
| Control Unit | Coordinates processor operations. |
| Instruction Decoder | Interprets instructions and generates control signals. |
| Memory (RAM) | Stores data and potentially program instructions. |
| Clock | Synchronizes processor operations. |
| Reset | Initializes the processor into a known state. |

These components will eventually work together to execute instructions through a structured fetch-decode-execute process.

---

## 4. Currently Implemented Instructions

The initial implementation includes the following operations:

| Instruction | Function |
|---|---|
| LOAD | Loads a value into the accumulator. |
| ADD | Performs addition. |
| SUB | Performs subtraction. |
| XOR | Performs bitwise exclusive OR. |
| HALT | Stops further instruction execution. |

AND and OR are planned for further implementation and verification.

### Example Program

The following is the conceptual instruction sequence used during simulation:

```asm
LOAD 5
ADD 3
SUB 4
XOR 6
HALT
```

Expected execution:

| Step | Operation | Accumulator |
|---|---|---|
| 1 | LOAD 5 | 5 |
| 2 | ADD 3 | 8 |
| 3 | SUB 4 | 4 |
| 4 | XOR 6 | 2 |
| 5 | HALT | 2 |

Expected final accumulator value:

```verilog
8'd2
```

The final testbench assertion and complete verification are still pending.

---

## 5. Repository Structure

The currently identified core project files are:

```text
project_1/
│
├── README.md
│
├── Mini_CPU.v
│
├── tb_Mini_CPU.v
│
└── Mini_CPU.xdc
```

This represents the known core source files, not a verified listing of every file currently present in the local Vivado project.

### Folder and File Explanation

#### 1. README.md

The documentation file for the repository.

It contains:
- Project introduction.
- Architecture overview.
- File descriptions.
- Installation requirements.
- Simulation instructions.
- Development roadmap.
- Deployment information.

#### 2. Mini_CPU.v

<details>
<summary><b>Main CPU design file</b></summary>

This is the primary Verilog source file containing the current CPU implementation.

Its responsibilities include:

- Defining the processor's hardware logic.
- Implementing the currently supported instructions.
- Handling clock-driven operations.
- Managing reset behavior.
- Maintaining processor state.
- Producing the accumulator and other observable signals.

The current implementation is relatively compact. Dedicated ALU, register-file, decoder and control-unit modules are planned as the architecture develops.

</details>

#### 3. tb_Mini_CPU.v

<details>
<summary><b>CPU testbench</b></summary>

The testbench is used to verify the processor without requiring physical FPGA hardware.

Its responsibilities include:

- Generating the simulation clock.
- Applying reset signals.
- Providing test instructions.
- Monitoring internal processor signals.
- Checking expected results.
- Observing instruction execution through waveforms.

The testbench allows us to identify logical errors before attempting hardware implementation.

</details>

#### 4. Mini_CPU.xdc

<details>
<summary><b>FPGA constraint file</b></summary>

XDC stands for Xilinx Design Constraints.

It defines hardware-related constraints for FPGA implementation.

The current clock constraint is:

```tcl
create_clock -period 10.000 [get_ports CLK]
```

This defines a 10 ns clock period, corresponding to a nominal 100 MHz clock.

**Important:** The actual top-level clock port must match `CLK`. Additional physical pin assignments and board-specific constraints will be required before programming an FPGA.

</details>

---

## 6. Software Requirements

### Required Software

| Software | Purpose |
|---|---|
| AMD Vivado 2026.1 | Verilog development, simulation and FPGA implementation |
| Git | Version control |
| GitHub Account | Source code hosting |

### Optional Tools

| Tool | Purpose |
|---|---|
| GTKWave | Viewing simulation waveforms |
| Icarus Verilog | Running Verilog simulations outside Vivado |
| Visual Studio Code | Editing Verilog source files |

No external Verilog package installation is currently required for the Vivado workflow.

### Installation

**Step 1: Install Vivado**

Download Vivado from the official AMD website:

https://www.amd.com/en/products/software/adaptive-socs-and-fpgas/vivado.html

During installation, select the FPGA device family and device support required for the Artix-7 target.

**Step 2: Install Git**

Download Git:

https://git-scm.com/downloads

**Step 3: Clone the repository**

Open PowerShell or Command Prompt:

```bash
git clone YOUR_REPOSITORY_URL
```

Navigate into the project directory:

```bash
cd project_1
```

Replace `YOUR_REPOSITORY_URL` with the actual GitHub repository URL.

---

## 7. How to Start the Project

### Method 1: Using Vivado

1. Open AMD Vivado 2026.1.
2. Create a new RTL project or open the existing Vivado project.
3. Select the target FPGA part:

   `xc7a35tcpg236-1`

4. Add `Mini_CPU.v` under Design Sources.
5. Add `tb_Mini_CPU.v` under Simulation Sources.
6. Add `Mini_CPU.xdc` under Constraints.
7. Set the appropriate top module for simulation.
8. Run Behavioral Simulation.

### Running Behavioral Simulation

In Vivado:

1. Open **Flow Navigator**.
2. Select **Simulation**.
3. Click **Run Simulation**.
4. Select **Run Behavioral Simulation**.
5. Wait for the simulator to initialize.
6. Inspect the waveform.

Signals worth observing:

- CLK
- RESET
- PC
- INSTRUCTION
- ACC
- HALTED

Signal names should be checked against the actual Verilog source.

### Expected Result

For the example instruction sequence:

```text
LOAD 5
ADD 3
SUB 4
XOR 6
HALT
```

The expected final accumulator value is:

```text
00000010
```

This is decimal 2.

---

## 8. Simulation and Verification

Behavioral simulation is an important part of this project.

It helps verify:

- Clock synchronization.
- Reset functionality.
- Instruction execution.
- Arithmetic operations.
- Logical operations.
- Processor state transitions.
- HALT behavior.

The waveform viewer provides a visual representation of the processor's internal signals over time.

Simulation screenshots and verified test results will be added to this repository as development progresses.

---

## 9. Can This Project Be Deployed?

**Yes. However, an FPGA hardware design is not deployed in the same way as a website or mobile application.**

There are three possible ways to publish and run this project.

### A. GitHub — Source Code Hosting

The repository can be hosted on GitHub.

This allows other developers to:
- Explore the Verilog source code.
- Download the project.
- Review development progress.
- Report issues.
- Contribute improvements.

### B. Vivado — Simulation and Synthesis

Vivado can be used to:

- Simulate the processor.
- Generate an RTL schematic.
- Perform synthesis.
- Perform implementation.
- Generate an FPGA bitstream.

### C. Physical FPGA Deployment

The eventual hardware target is an Artix-7 FPGA, potentially a Basys 3 development board.

The deployment process will be:

1. Complete the processor architecture.
2. Verify all instructions through simulation.
3. Add board-specific XDC pin constraints.
4. Run synthesis.
5. Run implementation.
6. Generate the bitstream.
7. Connect the FPGA board.
8. Program the FPGA through Vivado Hardware Manager.
9. Test the processor using physical inputs and outputs.

**Current limitation:** Physical deployment is a future milestone. The current XDC clock constraint alone is not sufficient for a complete board implementation.

---

## 10. Development Roadmap

The project is being developed incrementally.

| Feature | Status |
|---|---|
| Vivado project setup | Completed |
| Basic CPU implementation | Completed |
| LOAD instruction | Implemented |
| ADD instruction | Implemented |
| SUB instruction | Implemented |
| XOR instruction | Implemented |
| HALT instruction | Implemented |
| Behavioral simulation | Performed |
| Final testbench verification | Pending |
| AND instruction | Pending verification |
| OR instruction | Pending verification |
| Dedicated ALU | Planned |
| General-purpose registers | Planned |
| Program Counter | Further development |
| Instruction Register | Planned |
| Instruction Decoder | Planned |
| Control Unit | Planned |
| RAM integration | Planned |
| Complete CPU integration | Planned |
| RTL schematic verification | Pending |
| Synthesis | Pending |
| FPGA implementation | Pending |
| Physical FPGA testing | Planned |

---

## 11. Future Improvements

The following improvements are planned:

- Develop a dedicated ALU module.
- Introduce multiple general-purpose registers.
- Implement a structured instruction set architecture (ISA).
- Develop an instruction decoder.
- Implement a dedicated control unit.
- Introduce program memory and data memory.
- Implement a proper fetch-decode-execute cycle.
- Support conditional branching.
- Improve testbench coverage.
- Optimize the architecture.
- Deploy the processor on a physical FPGA board.

---

## 12. Learning Outcomes

Through this project, the following concepts are being explored:

- Verilog HDL.
- Digital logic design.
- Combinational and sequential circuits.
- Arithmetic Logic Units.
- Register-based architecture.
- Control unit design.
- Finite State Machines.
- Instruction Set Architecture.
- Computer organization and architecture.
- FPGA synthesis and implementation.
- Hardware simulation and verification.

---

## 13. Contributing

Suggestions, improvements and contributions are welcome.

If you find an issue or have an idea for improving the processor, feel free to open an issue or submit a pull request.

---

## 14. License

This project is intended for educational and learning purposes.

The repository uses the MIT License. See the `LICENSE` file for details.

---

**Project Status:** Under Active Development

**Primary Goal:** Build a functional 8-bit processor from the ground up using Verilog HDL and eventually validate it on physical FPGA hardware.
