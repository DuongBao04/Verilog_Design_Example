`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/29/2025 11:09:10 PM
// Design Name: 
// Module Name: mul_8b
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

// X * Y = (Xh·Yh << 8) + ((Xh·Yl + Xl·Yh) << 4) + (Xl·Yl)
module mul_8b(
    input  [7:0] x, y,
    output [15:0] prod
);
    wire [7:0] p0, p1, p2, p3;  
    wire [8:0] sum_mid;

    mul_4b m0 (.x(x[3:0]), .y(y[3:0]), .prod(p0)); // Xl * Yl
    mul_4b m1 (.x(x[7:4]), .y(y[3:0]), .prod(p1)); // Xh * Yl
    mul_4b m2 (.x(x[3:0]), .y(y[7:4]), .prod(p2)); // Xl * Yh
    mul_4b m3 (.x(x[7:4]), .y(y[7:4]), .prod(p3)); // Xh * Yh

    assign sum_mid = p1 + p2;

    assign prod = {p3, 8'b0000} + {sum_mid, 4'b0000} + p0;
endmodule
