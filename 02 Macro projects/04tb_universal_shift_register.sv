// Design and implement a parameterizable, N-bit Universal Shift Register in Verilog HDL using synthesizable behavioral RTL constructs
// Module Name: universal_shift_register
// Testbench File dependent on "06_universal_shift_register_i.sv"
// Parameter: DATA_WIDTH (integer, default value = 8)
// Difficulty: Medium

`timescale 1ps/1ps

module universal_shift_register_tb;
parameter DATA_WIDTH = 8;
reg s_in, clk, rst;
reg [1:0] mode;
reg [DATA_WIDTH-1:0] p_in;
wire s_out;
wire [DATA_WIDTH-1:0] p_out;

universal_shift_register #(.DATA_WIDTH(DATA_WIDTH)) usreg (s_in, clk ,rst, mode, p_in, s_out, p_out);

initial begin
    $dumpfile("usr.vcd");
    $dumpvars(0,universal_shift_register_tb);
    $monitor("%d %d",s_out, p_out);
end
always #5 clk = ~clk;
initial begin
    clk = 1'b0; s_in = 1'b0; rst = 1'b1; mode = 2'b00; p_in = 8'b0;
    #5; rst = 1'b0;
    #9; mode = 2'b01; s_in = 1'b1;
    #13; mode = 2'b10; s_in = 1'b0;
    #16; mode = 2'b11; p_in = 8'd97;
    #21; mode = 2'b00;
    #26; $finish;
end
endmodule