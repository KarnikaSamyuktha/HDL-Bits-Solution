// synthesis verilog_input_version verilog_2001
module top_module (
    input [3:0] in,
    output reg [1:0] pos  );
    always @(*)
        begin
            case (in)
                1,3,5,7,9,11,13,15 : pos=2'b0;
                2,6,10,14 : pos=2'b01;
                4,12 : pos=2'b10;
                8: pos=2'b11;
                default : pos=2'b0;
            endcase
        end
endmodule
