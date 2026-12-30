Traffic Light Controller Using FSM

Project Overview

This project implements a Traffic Light Controller using a Finite State Machine (FSM) in Verilog HDL. It controls traffic signals at a four-way intersection by switching between different states based on predefined timing intervals.

Objectives

- Design a traffic light controller using FSM.
- Implement state transitions using Verilog HDL.
- Control traffic signal timing using a counter.
- Implement synchronous reset functionality.

Working Principle

The controller operates using four states:

1. NS_GREEN_EW_RED: North-South traffic gets a green signal, while East-West traffic gets a red signal.
2. NS_YELLOW_EW_RED: North-South traffic gets a yellow signal before stopping.
3. NS_RED_EW_GREEN: East-West traffic gets a green signal, while North-South traffic gets a red signal.
4. NS_RED_EW_YELLOW: East-West traffic gets a yellow signal before stopping.

The controller continuously cycles through these four states using clock-based timing.

Technologies Used

- Verilog HDL
- Xilinx Vivado
- Finite State Machine (FSM)
- Digital Electronics

Key Features

- Four-state FSM architecture.
- Synchronous active-high reset.
- Counter-based timing control.
- Automatic traffic signal sequencing.
- Safe switching between traffic directions.

Applications

- Traffic signal management.
- Digital control systems.
- FSM-based embedded applications.

Conclusion

This project demonstrates the design of a traffic light controller using FSM in Verilog HDL. It provides practical understanding of sequential circuit design, state transitions, counters, and synchronous reset implementation.
