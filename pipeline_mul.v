`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/29/2025 11:04:43 PM
// Design Name: 
// Module Name: pipeline_mul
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


module pipeline_mul(
    input [63:0] x, y,
    input clk, reset,
    
    output   [127:0]  prod
);

reg [63:0] xtmp, ytmp;
wire [63:0]  pp1, pp2, pp3, pp4;
reg  [63:0]  temp1, temp2, temp3, temp4;//registers for pp

always@(posedge clk) begin
    xtmp <= x  ;
    ytmp <= y  ;
    temp1 <= pp1;
    temp2 <= pp2;
    temp3 <= pp3;
    temp4 <= pp4;
end

mul_32b m320 (.x(x[31:0]), .y(y[31:0]), .prod(p0)); // Xl * Yl
mul_32b m321 (.x(x[63:32]), .y(y[31:0]), .prod(p1)); // Xh * Yl
mul_32b m322 (.x(x[31:0]), .y(y[63:32]), .prod(p2)); // Xl * Yh
mul_32b m323 (.x(x[63:32]), .y(y[63:32]), .prod(p3)); // Xh * Yh

endmodule
