`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/29/2025 11:33:48 PM
// Design Name: 
// Module Name: mul_32b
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


module mul_32b(
    input [31:0] x, y,
    output [63:0] prod
);
wire [31:0] p0, p1, p2, p3;  
wire [32:0] sum_mid;

mul_16b m160 (.x(x[15:0]), .y(y[15:0]), .prod(p0)); // Xl * Yl
mul_16b m161 (.x(x[31:16]), .y(y[15:0]), .prod(p1)); // Xh * Yl
mul_16b m162 (.x(x[15:0]), .y(y[31:16]), .prod(p2)); // Xl * Yh
mul_16b m163 (.x(x[31:16]), .y(y[31:16]), .prod(p3)); // Xh * Yh

assign sum_mid = p1 + p2;

assign prod = {p3, 32'b0000} + {sum_mid, 16'b0000} + p0;    
endmodule
