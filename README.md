# ARM-Subset CPU in Verilog

A progression of digital hardware designs implemented in Verilog and synthesized on the **Altera DE0-Nano FPGA (Intel Cyclone IV)**. The project evolves from parametrized combinational components to a fully functional multi-cycle CPU.

## Project Structure

| Directory | Description |
|-----------|-------------|
| `LAB1/` | Parametrized ALU, register file, and combinational building blocks |
| `LAB2/` | ALU datapath with FSM controller including Booth's multiplier |
| `LAB3/` | Single-cycle processor — full datapath + control unit |
| `LAB4_5/` | Multi-cycle processor — shared datapath, branch support, link register |

---

## LAB1 — Core Components

Parametrized components reused across all designs.

**ALU** (`ALU.v`) — N-bit, 8-operation arithmetic/logic unit
- Operations: ADD, SUB, B−A, AND, AND-NOT, OR, XOR, XNOR
- Status flags: Carry, Overflow, Zero, Negative

**Register File** (`register_file.v`) — parametrized width, 4 registers, 2-read 1-write, synchronous write with reset

**Supporting modules:** `mux_2x1.v`, `mux_4x1.v`, `decoder_2x4.v`, `reg_w_rst_en.v`, `reg_w_sync_reset.v`, `reg_w_shft.v`

---

## LAB2 — ALU Datapath with Booth's Multiplier

Extends LAB1 into a complete datapath driven by a finite state machine controller.

**Supported operations:** ADD, SUB, AND, OR, XOR, BIC, **MUL (Booth's algorithm)**

Booth's multiplier FSM (`controller.v`):
```
MUL_INIT → MUL_COMPR0 → MUL_COMPR1 → MUL_ADD ↔ MUL_SHR → MUL_WRITE
```
- Signed multiplication via 2's complement correction
- Accumulator + shift-register (Q) structure with step counter
- Overflow detection per step

---

## LAB3 — Single-Cycle Processor

A complete single-cycle CPU implementing a simplified ARM-like instruction set.

### Architecture

```
                    ┌──────────────────────────────────────────┐
                    │           Single-Cycle CPU               │
                    │                                          │
  ┌──────────────┐  │  ┌───────────┐   ┌──────────────────┐   │
  │  Instruction │  │  │    PC     │──►│   Register File  │   │
  │   Memory     │◄─┼──│  (reg)    │   │   (16 × 32-bit)  │   │
  └──────┬───────┘  │  └───────────┘   └────────┬─────────┘   │
         │ instr    │       ▲           RD1 ▼    │ RD2         │
         ▼          │  ┌────┴────┐   ┌──────────────────┐     │
  ┌──────────────┐  │  │  add4  │   │  Shifter + ALU   │     │
  │  Controller  │  │  └─────────┘   │    (32-bit)      │     │
  │  (op/funct → │  │                └────────┬─────────┘     │
  │  ctrl signals│  │                         │ result        │
  └──────────────┘  │  ┌────────────┐         ▼               │
                    │  │    Data    │◄── ALU result / DataOut  │
                    │  │   Memory   │                          │
                    │  └────────────┘                          │
                    └──────────────────────────────────────────┘
```

### Supported Instructions

| Instruction | Format | Operation |
|-------------|--------|-----------|
| `ADD Rd, Rn, Rm` | Data proc | `Rd ← Rn + Rm` |
| `SUB Rd, Rn, Rm` | Data proc | `Rd ← Rn − Rm` |
| `AND Rd, Rn, Rm` | Data proc | `Rd ← Rn AND Rm` |
| `ORR Rd, Rn, Rm` | Data proc | `Rd ← Rn OR Rm` |
| `LSL Rd, Rm, #n` | Data proc | `Rd ← Rm << n` |
| `LSR Rd, Rm, #n` | Data proc | `Rd ← Rm >> n` |
| `CMP Rn, Rm` | Data proc | Sets Z flag, no write-back |
| `LDR Rd, [Rn, #imm]` | Memory | `Rd ← Mem[Rn + imm]` |
| `STR Rs, [Rn, #imm]` | Memory | `Mem[Rn + imm] ← Rs` |

### Key Source Files

| File | Description |
|------|-------------|
| `single_cycle_processor.v` | Top-level: connects DataPath and Controller |
| `DataPath_verilog.v` | PC, register file, ALU, shifter, memories, muxes |
| `controller_single_cycle.v` | Combinational control decoder (op + funct → signals) |
| `ALU.v` | 32-bit parametrized ALU with all flags |
| `regFile16.v` | 16-register × 32-bit file, 2-read 1-write |
| `instruction_memory.v` | ROM with annotated test program |
| `data_memory.v` | Synchronous read/write RAM |
| `shifter.v` | Barrel shifter: LSL / LSR |
| `extender.v` | 12-bit immediate → 32-bit extension |

### Sample Test Program

```
LDR r0, [r1, 0]     # r0 ← 4
LDR r1, [r3, 4]     # r1 ← 6
ADD r2, r1, r0      # r2 ← 10
STR r2, [r0, 4]     # Mem[8] ← 10
LSL r0, r0, 2       # r0 ← 16
LSR r0, r0, 1       # r0 ← 8
ORR r1, r0, r1      # r1 ← 0xE
AND r0, r1, r0      # r0 ← 8
SUB r0, r1, r0      # r0 ← 6
```

---

## LAB4_5 — Multi-Cycle Processor

Extends the single-cycle design into a multi-cycle architecture where the datapath is shared across execution stages.

### FSM Control States

```
FETCH → DECODE → EXECUTE1 → [EXECUTE2 → EXECUTE3]
```

Data-processing instructions complete in EXECUTE1. Memory and branch instructions use additional cycles.

### Additional Instructions

| Instruction | Description |
|-------------|-------------|
| `MOV Rd, #imm` | Load immediate |
| `B #imm` | Unconditional branch |
| `BL #imm` | Branch with link — saves return address to LR |
| `BX Rn` | Branch indirect — `PC ← Rn` |
| `BEQ / BNE #imm` | Conditional branch on Z flag |
| `BCS / BCC #imm` | Conditional branch on C flag |

---

## Tools

- **Language:** Verilog (IEEE 1364)
- **FPGA:** Altera DE0-Nano — Intel Cyclone IV EP4CE22F17C6
- **Toolchain:** Intel Quartus Prime 20.1 Lite
- **Simulation:** ModelSim-Altera

## Opening a Project

1. Install [Intel Quartus Prime Lite](https://www.intel.com/content/www/us/en/products/details/fpga/development-tools/quartus-prime/resource.html) (free)
2. Open the `.qpf` file in the relevant lab folder
3. Compile: **Processing → Start Compilation**
4. Simulate: **Tools → Run Simulation Tool → RTL Simulation**
5. Program board: **Tools → Programmer** (requires DE0-Nano + USB-Blaster)

---

## License

See [LICENSE](LICENSE).
