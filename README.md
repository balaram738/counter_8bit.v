cat << 'EOF' > ~/counter_8bit/README.md
# 8-Bit Synchronous Up/Down Counter (`counter_8bit`)

Phase 1 of my VLSI design & verification portfolio, built and simulated in Ubuntu WSL2 using open-source EDA tools.

## Features
- 8-bit synchronous up/down counter with active-low synchronous reset (`rst_n`), `enable`, and `up_down` control
- Overflow/underflow `wrap` detection flag
- Self-checking Verilog testbench (`tb/tb_counter_8bit.v`) covering reset, count up/down wrap-around, and enable pause
- Generic synthesis verified with Yosys 0.33 (9 cells, 0 latches, optimized `$sdffe`/`$sdff` logic)

## Project Structure
- `src/counter_8bit.v` — RTL design
- `tb/tb_counter_8bit.v` — Self-checking testbench
- `sim/Makefile` — Simulation runner (`iverilog` / `vvp`)
- `config.json` — OpenLane configuration (ready for Sky130 physical implementation)

## Current Status
- **RTL & Simulation:** Verified (`PASS: All counter_8bit checks passed.`, 2800 ns VCD dump)
- **Generic Synthesis:** Verified (Yosys 0.33 — 9 cells, 0 latches)
- **Physical Layout (GDSII):** Pending (OpenLane/OpenROAD + Sky130 Docker daemon setup)

## How to Run Simulation
```bash
make -f sim/Makefile sim
