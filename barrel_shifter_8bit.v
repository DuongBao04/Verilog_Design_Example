`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/30/2025 10:25:28 AM
// Design Name: 
// Module Name: barrel_shifter_8bit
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


module barrel_shifter_8bit(
    input [7:0] data_in,
    input [2:0] shift,
    
    output [7:0] out
);

wire [7:0] x, y;

//4 bit shift
mux2X1  ins_47 (.in0(data_in[7]),.in1(1'b0),.sel(shift[2]),.out(x[7]));
mux2X1  ins_46 (.in0(data_in[6]),.in1(1'b0),.sel(shift[2]),.out(x[6]));
mux2X1  ins_45 (.in0(data_in[5]),.in1(1'b0),.sel(shift[2]),.out(x[5]));
mux2X1  ins_44 (.in0(data_in[4]),.in1(1'b0),.sel(shift[2]),.out(x[4]));
mux2X1  ins_43 (.in0(data_in[3]),.in1(data_in[7]),.sel(shift[2]),.out(x[3]));
mux2X1  ins_42 (.in0(data_in[2]),.in1(data_in[6]),.sel(shift[2]),.out(x[2]));
mux2X1  ins_41 (.in0(data_in[1]),.in1(data_in[5]),.sel(shift[2]),.out(x[1]));
mux2X1  ins_40 (.in0(data_in[0]),.in1(data_in[4]),.sel(shift[2]),.out(x[0]));


// 2 bit shift
mux2X1 inst_27 (.in0(x[7]), .in1(1'b0), .sel(shift[1]), .out(y[7]));
mux2X1 inst_26 (.in0(x[6]), .in1(1'b0), .sel(shift[1]), .out(y[6]));
mux2X1 inst_25 (.in0(x[5]), .in1(x[7]), .sel(shift[1]), .out(y[5]));
mux2X1 inst_24 (.in0(x[4]), .in1(x[6]), .sel(shift[1]), .out(y[4]));
mux2X1 inst_23 (.in0(x[3]), .in1(x[5]), .sel(shift[1]), .out(y[3]));
mux2X1 inst_22 (.in0(x[2]), .in1(x[4]), .sel(shift[1]), .out(y[2]));
mux2X1 inst_21 (.in0(x[1]), .in1(x[3]), .sel(shift[1]), .out(y[1]));
mux2X1 inst_20 (.in0(x[0]), .in1(x[2]), .sel(shift[1]), .out(y[0]));

// 1 bit shift
mux2X1 inst_7 (.in0(y[7]), .in1(1'b0), .sel(shift[0]), .out(out[7]));
mux2X1 inst_6 (.in0(y[6]), .in1(y[7]), .sel(shift[0]), .out(out[6]));
mux2X1 inst_5 (.in0(y[5]), .in1(y[6]), .sel(shift[0]), .out(out[5]));
mux2X1 inst_4 (.in0(y[4]), .in1(y[5]), .sel(shift[0]), .out(out[4]));
mux2X1 inst_3 (.in0(y[3]), .in1(y[4]), .sel(shift[0]), .out(out[3]));
mux2X1 inst_2 (.in0(y[2]), .in1(y[3]), .sel(shift[0]), .out(out[2]));
mux2X1 inst_1 (.in0(y[1]), .in1(y[2]), .sel(shift[0]), .out(out[1]));
mux2X1 inst_0 (.in0(y[0]), .in1(y[1]), .sel(shift[0]), .out(out[0]));                                      
                                      
endmodule                             
                                      