# FSM Based Voting Machine using Verilog

## Project Overview
This project implements an FSM (Finite State Machine) based Electronic Voting Machine using Verilog HDL.

The voting machine supports:

- 4 Candidates (A, B, C, D)
- Voting Mode
- Tally Mode
- One voter can vote only once
- Duplicate vote prevention
- FSM state-based control
- Simulation using Icarus Verilog and GTKWave

---

## FSM States

1. IDLE
2. WAIT_FOR_VOTER
3. VOTING
4. VOTE_CAST
5. LOCK
6. TALLY

State Flow:

IDLE
→ WAIT_FOR_VOTER
→ VOTING
→ VOTE_CAST
→ LOCK
→ WAIT_FOR_VOTER
→ TALLY

---

## Block Diagram

![FSM](images/block_diagram.jpeg)


---

## FSM State Diagram
## Workflow
## logic

![FSM](images/LOGIC.jpeg)



## Simulation Result

Vote Results:

A = 1
B = 0
C = 1
D = 0

---

## Run Instructions

Compile:

```bash
iverilog -o vote_sim voting_machine.v tb_voting_machine.v
```

Run:

```bash
vvp vote_sim
```

Open waveform:

```bash
gtkwave dump.vcd
```

---

## Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- VS Code

---

## Waveform

![Waveform](images/Output_Waveform.png)
