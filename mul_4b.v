`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/29/2025 10:44:44 PM
// Design Name: 
// Module Name: mul_4b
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

//X * Y = (Xh*Yh << 4) + ((Xh*Yl + Xl*Yh) << 2) + (Xl*Yl)
module mul_4b(
    input [3:0] x, y,
    output [7:0] prod
);

wire [3:0] p0, p1, p2, p3;
wire [4:0] sum_mid;

mul_2b m0 (.x(x[1:0]), .y(y[1:0]), .prod(p0)); // Xl * Yl
mul_2b m1 (.x(x[3:2]), .y(y[1:0]), .prod(p1)); // Xh * Yl
mul_2b m2 (.x(x[1:0]), .y(y[3:2]), .prod(p2)); // Xl * Yh
mul_2b m3 (.x(x[3:2]), .y(y[3:2]), .prod(p3)); // Xh * Yh
    
assign sum_mid = p1 + p2; 

assign prod = {p3, 4'b0000} + {sum_mid, 2'b00} + p0;    
    
endmodule
