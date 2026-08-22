`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.07.2026 20:45:57
// Design Name: 
// Module Name: RAM8_8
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


module RAM8_8(
    input clk,
    input rst,
    input w_en,
    input [2:0] w_adder,
    input [7:0] data_in,
    input rd_enb,
    input [2:0] rd_adder,
    output reg [7:0] data_out
    );
    reg [7:0]mem[7:0];
    integer i;
    always@(posedge clk)
    begin
     if(rst)
      begin
       for(i=0;i<=7;i=i+1)
       mem[i]<=0;
       data_out=0;
       end
      else
       if(w_en)
        mem[w_adder]<=data_in;
       else if(rd_enb)
        data_out<=mem[rd_adder];
      end
endmodule
