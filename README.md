# Parameterized Asynchronous FIFO in Verilog

A synthesizable, parameterized Asynchronous FIFO designed for safe Clock Domain Crossing (CDC) between independent write (`wr_clk`) and read (`rd_clk`) clock domains.

## Architecture Features
- **Dual-Port Memory Array:** Parameterizable `DATA_WIDTH` (default: 8) and `ADDR_WIDTH` (default: 4, depth = 16).
- **Gray Code Pointers:** Binary-to-Gray conversion ensures only 1 bit toggles per increment, preventing multi-bit metastability.
- **2-FF Synchronizers:** Two-stage flip-flop synchronizers transfer `wr_gray` and `rd_gray` pointers safely across clock domains.
- **Full / Empty Flag Generation:** Extra MSB pointer comparison detects `full` in the write domain and `empty` in the read domain.

## Simulation Results (GTKWave)
![Async FIFO Waveform](Async_FIFO_Waveform.png)

## How to Run (Icarus Verilog & GTKWave)
```bash
iverilog -o async_fifo.vvp async_fifo.v tb_async_fifo.v
vvp async_fifo.vvp
gtkwave async_fifo.vcd
