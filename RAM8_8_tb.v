`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.07.2026 21:06:17
// Design Name: 
// Module Name: RAM8_8_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module RAM8_8_tb( );
reg clk,rst,w_en,rd_enb;
reg [2:0]w_adder;
reg [2:0]rd_adder;
reg [7:0]data_in;
wire [7:0]data_out;

RAM8_8 dut(clk,rst,w_en,w_adder,data_in,rd_enb,rd_adder,data_out);
initial
 begin
  {clk,rst,w_en,w_adder,data_in,rd_enb,rd_adder}=0;
 end
always #5 clk=~clk;
 initial
   begin
    rst=1;
    #10;
    rst=0;
    w_en=1;
    rd_enb=0;
    w_adder=3'b100;
    data_in=5;
    #10;
    w_en=1;
    w_adder=3'b101;
    data_in=10;
    #10;
    w_en=0;
    rd_enb=1;
    rd_adder=3'b100;
    #10;
    rd_adder=3'b101;
    #10;
    $finish;
   end
endmodule
