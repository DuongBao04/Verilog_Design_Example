`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/30/2025 11:15:24 AM
// Design Name: 
// Module Name: sub_8bit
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


module sub_8bit(
    input [7:0] a, b,
    output [7:0] sum,
    output bout // borrow out
);
    wire [7:0] ib = ~b;
    wire cout;

    full_adder_8b fa8_inst (
        .a(a),
        .b(ib),
        .cin(1'b1),
        .sum(sum),
        .cout(cout)
    );

    assign bout = ~cout;  // borrow = NOT(carry out)
endmodule

