// Design a Digital Combination Lock which has four input password, takes input from user one by one.
// Design it so that it behaves like ordinary lock with trigger wrong and correct password and opens once when user input its lock password correctly
// Difficulty level: Beginner

// iverilog -o simout.vvp './07_Digital_Combination_Lock_b.sv' './07tb_Digital_Combination_Lock_b.sv' && vvp simout.vvp && gtkwave dcl.vcd

module digital_combinational_lock #(
    parameter password = 16'h9876
)(
    input clk, rst,
    input [3:0] pass_in,
    output reg correct, invalid_input, next_input,
    output reg [3:0] passcode
);
reg [1:0] state;
always @(posedge clk or posedge rst) begin
    if (rst) begin
            invalid_input <= 1'b0;
            correct <= 1'b0;
            passcode <= 4'b0000;
            state <= 2'b00;
            next_input <= 1'b0;
    end 
    else begin
        correct <= 1'b0;
        invalid_input <= 1'b0;
        next_input <= 1'b0;

        case (state)
            2'b00 : begin
                passcode <= 4'b0000;
                if (pass_in == password[15:12]) begin
                    passcode[3] <= 1'b1;
                    state <= 2'b01;
                    next_input <= 1'b1;
                end else begin
                    invalid_input <= 1'b1;
                    state <= 2'b00;
                end 
            end

            2'b01 : begin 
                if (pass_in == password[11:8]) begin
                    passcode[2] <= 1'b1;
                    state <= 2'b10;
                    next_input <= 1'b1;
                end
                else begin
                    invalid_input <= 1'b1;
                    state <= 2'b00;
                end
            end

            2'b10 : begin 
                if (pass_in == password[7:4]) begin
                    passcode[1] <= 1'b1;
                    state <= 2'b11;
                    next_input <= 1'b1;
                end
                else begin
                        invalid_input <= 1'b1;
                        state <= 2'b00;
                    end
            end
            2'b11 : begin 
                if (pass_in == password[3:0]) begin
                    passcode[0] <= 1'b1;
                    state <= 2'b00;
                    correct <= 1'b1;
                    next_input <= 1'b1;
                end else begin
                    invalid_input <= 1'b1;
                    state <= 2'b00;
                end
            end
            default: state <= 2'b00;
        endcase
    end
end
endmodule