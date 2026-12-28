# RV32I 5-Stage Pipelined Processor Architecture

## 1. Overview

A 32-bit RISC-V processor implementing a selected
RV32I instruction subset using a five-stage pipeline.

## 2. Pipeline Stages

1. IF - Instruction Fetch
2. ID - Instruction Decode
3. EX - Execute
4. MEM - Memory Access
5. WB - Write Back

## 3. Pipeline Registers

- IF/ID
- ID/EX
- EX/MEM
- MEM/WB

## 4. Main Hardware Units

- Program Counter
- Instruction Memory
- Instruction Decoder
- Control Unit
- Register File (32 x 32-bit)
- Immediate Generator
- ALU
- Branch Unit
- Data Memory
- Forwarding Unit
- Hazard Detection Unit

## 5. Design Configuration

- Architecture: RISC-V RV32I subset
- Data width: 32 bits
- Instruction width: 32 bits
- Register count: 32
- Pipeline stages: 5
- Register x0: Hardwired to zero
- HDL: SystemVerilog

## 6. Verification

- Verilator
- GTKWave
- Unit-level testbenches
- Processor integration testbench

## 7. ASIC Implementation

- Synthesis: Yosys
- Physical design: OpenROAD
- Target PDK: SKY130

## 8. Project Deadline

28 January 2027
