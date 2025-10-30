`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/29/2025 08:02:33 PM
// Design Name: 
// Module Name: full_adder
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


module full_adder(
    input [3:0] a, b,
    input cin,
    output [3:0] sum,
    output cout
);

wire [4:0] carry;
assign carry[0] = cin;
assign cout = carry[4];

genvar i;
generate
    for (i = 0;i<4;i = i + 1) begin : FA
        full_adder_1bit full_add_inst(
            .a(a[i]),
            .b(b[i]),
            .cin(carry[i]),
            .sum(sum[i]),
            .cout(carry[i+1])
        );
    end
endgenerate

endmodule
