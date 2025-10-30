`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/29/2025 09:09:58 PM
// Design Name: 
// Module Name: mul_2b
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


module mul_2b(
    input [1:0] x, y,
    output [3:0] prod
);
wire [1:0] carry;

assign prod[0] = x[0] & y[0];
assign {carry,prod[1]} = (x[1] & y[0]) + (x[0] & y[1]);
assign {prod[3],prod[2]} = carry[0] + (x[1] & y[1]);

endmodule
