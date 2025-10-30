`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/30/2025 11:03:28 AM
// Design Name: 
// Module Name: full_adder_8b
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


module full_adder_8b(
    input [7:0] a, b,
    input cin,
    
    output [7:0] sum,
    output cout
);
wire carry;

full_adder fa4_low (
    .a(a[3:0]),
    .b(b[3:0]),
    .cin(cin),
    .sum(sum[3:0]),
    .cout(carry) 
);

full_adder fa4_high (
    .a(a[7:4]),
    .b(b[7:4]),
    .cin(carry),
    .sum(sum[7:4]),
    .cout(cout) 
);

endmodule
