`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/29/2025 11:27:57 PM
// Design Name: 
// Module Name: mul_16b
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


module mul_16b(
    input [15:0] x, y,
    output [31:0] prod
);
wire [15:0] p0, p1, p2, p3;  
wire [16:0] sum_mid;

mul_8b m0 (.x(x[7:0]), .y(y[7:0]), .prod(p0)); // Xl * Yl
mul_8b m1 (.x(x[15:8]), .y(y[7:0]), .prod(p1)); // Xh * Yl
mul_8b m2 (.x(x[7:0]), .y(y[15:8]), .prod(p2)); // Xl * Yh
mul_8b m3 (.x(x[15:8]), .y(y[15:8]), .prod(p3)); // Xh * Yh

assign sum_mid = p1 + p2;

assign prod = {p3, 16'b0000} + {sum_mid, 8'b0000} + p0;    
    
    
    
endmodule
