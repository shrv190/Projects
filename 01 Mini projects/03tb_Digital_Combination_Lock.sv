// Design a Digital Combination Lock which has four input password, takes input from user one by one.
// Design it so that it behaves like ordinary lock with trigger wrong and correct password and opens once when user input its lock password correctly
// Difficulty level: Beginner
// Testbench file

// iverilog -o simout.vvp './07_Digital_Combination_Lock_b.sv' './07tb_Digital_Combination_Lock_b.sv' && vvp simout.vvp && gtkwave dcl.vcd

`timescale 1ps/1ps

module digital_combinational_lock_tb;
reg clk, rst;
reg [3:0] pass_in;
wire correct, invalid_input, next_input;
wire [3:0] passcode;
parameter password = 16'h9876;

digital_combinational_lock #(.password(password)) dcl (clk, rst, pass_in, correct, invalid_input, next_input, passcode);

initial begin
    $dumpfile("dcl.vcd");
    $dumpvars(0,digital_combinational_lock_tb);
    $monitor("passin=%d passcode=%b", pass_in, passcode);
end
always #5 clk = ~clk;
initial begin
    #0; clk = 1'b0; rst = 1'b1; pass_in = 4'b0000; 
    #4; rst = 1'b0; pass_in = 4'd9;
    #10; pass_in = 4'd8;
    #10; pass_in = 4'd7;
    #10; pass_in = 4'd6;
    wait(correct);
    #15 $finish;
end
endmodule