# 8x8-RAM-Read-Write-Memory-using-Verilog-HDL

A Verilog HDL-based synchronous 8x8 RAM module designed to store and retrieve 8-bit data using separate write and read address ports. The design supports independent write-enable and read-enable control with synchronous reset.

**Features**

Synchronous 8-location x 8-bit RAM
Separate write address and read address ports
Independent write-enable and read-enable control
Synchronous reset that clears all memory locations
Verilog testbench for functional verification
Behavioral simulation using Xilinx Vivado

**Module**

RAM8_8 – Core memory module containing an 8x8 register array. Writes input data to the specified write address when write-enable is asserted, and outputs data from the specified read address when read-enable is asserted.

**Project Working**

The RAM module contains an 8-location memory array, with each location storing 8-bit data. On reset, all memory locations are cleared and the data output is set to zero.
When the write-enable signal (w_en) is asserted, the input data (data_in) is written into the memory location pointed to by the write address (w_adder) on the rising edge of the clock.
When the read-enable signal (rd_enb) is asserted (and write is not active), the data stored at the location pointed to by the read address (rd_adder) is driven onto the output (data_out) on the rising edge of the clock.
Since write and read share the same always block with w_en taking priority, only one operation (write or read) is performed per clock cycle.

**Verification**

A Verilog testbench (RAM8_8_tb) was developed to verify:
Reset behavior of the memory array
Write operation to specific addresses
Read operation from specific addresses
Correct data retention and retrieval across different addresses
Independent operation of write-enable and read-enable signals

**Simulation**

The design was verified using behavioral simulation in Xilinx Vivado.
The simulation waveform demonstrates reset initialization, writing different data values to address 4 and address 5, followed by reading back the data from both addresses to confirm correct storage.

**Tools & Technologies**

Verilog HDL
Xilinx Vivado
RAM/Memory Design
RTL Design
Digital Logic
Functional Verification
