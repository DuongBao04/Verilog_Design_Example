`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/29/2025 08:32:13 PM
// Design Name: 
// Module Name: dualport_ram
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


module dualport_ram(
    input clk,
    input wr_en_a, wr_en_b,
    input [2:0] addr_a, addr_b,
    input [127:0] data_in_a, data_in_b,
    
    output reg [127:0] data_out_a, data_out_b    
);

reg [127:0] ram_vector [7:0];
reg [2:0] read_addr_a, read_addr_b;

always@(posedge clk) begin
    if (wr_en_a) ram_vector[addr_a] <= data_in_a;
    else data_out_a <= ram_vector[addr_a];
end

always @ (posedge clk) begin
    if (wr_en_b)
        ram_vector[addr_b]   <= data_in_b            ;//write the data into ram vector when write/read enable is 1
    else
        data_out_b           <= ram_vector[addr_b]   ;//read the data from ram vector
end  

endmodule
