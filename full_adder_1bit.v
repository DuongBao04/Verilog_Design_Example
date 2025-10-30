`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/29/2025 08:06:18 PM
// Design Name: 
// Module Name: full_adder_1bit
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


module full_adder_1bit(
    input a,b, cin,
    output sum, cout
    );
    
    wire absum;
    wire [1:0] carry;
    
    half_adder h1(
        .a(a),
        .b(b),
        .sum(absum),
        .cout(carry[0])
    );
    
    half_adder h2 (
        .a(cin),
        .b(absum),
        .sum(sum),
        .cout(carry[1])
    );
    
    assign cout = carry[1] | carry[0];
    
endmodule
