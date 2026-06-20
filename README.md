# FPGA Traffic Light Controller

## Project Overview

This project implements a Traffic Light Controller using Verilog HDL and Finite State Machine (FSM) design methodology.

The controller manages traffic flow between North-South and East-West directions using a sequence of traffic states.

---

## Features

✔ Finite State Machine Design

✔ Verilog HDL Implementation

✔ Testbench Verification

✔ GTKWave Simulation

✔ FPGA Deployment Ready

✔ GitHub Portfolio Ready

---

## Architecture

![Architecture](images/architecture.png)

---

## FSM Diagram

![FSM](images/fsm_diagram.png)

---

## State Transition Table

![State Table](images/state_table.png)

---

## Waveform Result

![Waveform](waveforms/waveform.png)

---

## FSM States

| State | North-South | East-West |
|---------|---------|---------|
| S0 | Green | Red |
| S1 | Yellow | Red |
| S2 | Red | Green |
| S3 | Red | Yellow |

---

## Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Vivado

---

## Folder Structure

```text
rtl/
tb/
constraints/
simulation/
waveforms/
images/
reports/
docs/
```

---

## How To Run

```bash
iverilog -o traffic rtl/*.v tb/*.v
vvp traffic
gtkwave traffic.vcd
```

---

## Learning Outcomes

- Finite State Machines
- FPGA Design
- RTL Coding
- Testbench Development
- Waveform Verification

---

## Author

Garv Vashisht