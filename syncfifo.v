`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/30/2025 07:53:20 AM
// Design Name: 
// Module Name: syncfifo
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


module syncfifo(
    input clk, reset,
    input write_en,
    input read_en,
    
    input [7:0] data_in,
    output full, empty,
    output reg [7:0] out
);
    
reg [7:0] memory_vec [7:0];
reg [2:0] write_pointer, read_pointer;

reg [3:0] count;
assign full = (count == 4'd8);
assign empty = (count == 4'd0);

always@(posedge clk or posedge reset) begin
    if (reset) begin
        write_pointer <= 0;
    end else begin
        if (write_en == 1 && !full) begin
            memory_vec[write_pointer] <= data_in;
            write_pointer <= write_pointer + 3'b1;
        end
    end
end

always@(posedge clk or posedge reset) begin
    if (reset) begin
        read_pointer  <= 0;
    end else begin
        if (read_en  == 1 && !empty) begin
            out <= memory_vec[read_pointer];
            read_pointer <= read_pointer + 3'b1;
        end
    end
end     


always@(posedge clk or posedge reset) begin
    if (reset) begin
        count <= 4'b0;
    end else begin
        case({write_en, read_en})
            2'b10: count <= count + 1'b1;
            2'b01: count <= count - 1'b1;
            default: count <= count;
        endcase
    end
end
    
endmodule
