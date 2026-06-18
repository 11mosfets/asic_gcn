# ASIC Acceleration for Graph Convolutional Neural Networks (GCNs)

🌐 **Live Website**: [https://asic-gcn.pages.dev](https://asic-gcn.pages.dev)

## Overview
This repository contains the RTL design, synthesis, and physical implementation of a low-power, high-throughput ASIC module specifically designed to accelerate Graph Convolutional Neural Network (GCN) inference. 

By leveraging **Coordinate List (COO)** sparse matrix representations, the design minimizes the memory footprint while maximizing computational efficiency across specialized **Transformation** and **Combination** phases.

---

## Design Flow & Methodology

### 1. RTL Design in Verilog
The entire system architecture was implemented from scratch using **Verilog HDL**. The design is split into distinct pipelines to handle sparse matrix-vector multiplication efficiently:
*   **Transformation Block**: Fetches inputs and features, executing the intensive matrix transformations utilizing a highly parallelized Vector Multiplier array consisting of 16 adders.
*   **Combination Block**: Aggregates the transformed vectors, utilizing custom COO-Edge and COO-Node Selectors to manage sparse topological structures.
*   **Memory Management**: Custom memory interfaces (`FM_WM Memory` and `FM_WM_ADJ Memory`) control internal data movement and intermediate storage.
*   **Output Stage**: Features a dedicated hardware `ARGMAX` block for efficient classification generation.

### 2. Logic Synthesis
The Verilog RTL was synthesized into a gate-level netlist using **Synopsys Design Compiler**. During this phase, critical paths were analyzed, and aggressive optimizations were applied to hit stringent timing constraints while minimizing power overhead.

### 3. Place & Route (Physical Design)
Physical implementation was carried out using **Cadence Innovus**. The backend flow was fully automated and driven by custom **TCL scripts**. The physical design flow included:
*   Floorplanning and Power Planning (Rings and Stripes)
*   Standard Cell Placement
*   Clock Tree Synthesis (CTS) to ensure minimal clock skew
*   Signal Routing
*   Post-Layout Timing Analysis and Optimization

---

## Post-Layout Performance Metrics

After completing the full physical design flow in Cadence Innovus, the ASIC achieved the following post-layout metrics:

*   ⏱️ **Latency**: **66.55 ns** (Total End-to-End Latency @ 15.03 MHz)
*   ⚡ **Power**: **4.81 mW** (Total Average Power)
*   📐 **Area**: **20,980 µm²** (Standard + Filler Cells Area)
*   🧩 **Logic Size**: **29,978 Gates** (~10,076 Standard Cells)

---

## Directory Structure
- `/rtl`: Verilog source code for all modules (Transformation, Combination, Top Level).


## Author
**Akshat Baranwal**  
