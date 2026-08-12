// Design and implement a parameterizable, N-bit Universal Shift Register in Verilog HDL using synthesizable behavioral RTL constructs
// Module Name: universal_shift_register
// Parameter: DATA_WIDTH (integer, default value = 8)
// Difficulty: Medium

module universal_shift_register
#(
    parameter DATA_WIDTH = 8
)(
    input s_in, clk, rst,
    input [1:0] mode,
    input [DATA_WIDTH-1:0] p_in,
    output reg s_out,
    output reg [DATA_WIDTH-1:0] p_out
);
always @(posedge clk or posedge rst) begin
    if (rst) begin
        s_out <= 1'b0;
        p_out <= {DATA_WIDTH{1'b0}};
    end else begin
        case (mode)
            2'b00: begin // Hold
                p_out <= p_out;
            end
            2'b01: begin // Shift Left
                p_out <= {p_out[DATA_WIDTH-2:0], s_in};
                s_out <= p_out[DATA_WIDTH-1];
            end
            2'b10: begin // Shift Right
                p_out <= {s_in, p_out[DATA_WIDTH-1:1]};
                s_out <= p_out[0];
            end
            2'b11: begin // Parallel load
                p_out <= p_in;
            end
            default: p_out <= p_out;
        endcase
    end
end
endmodule