module top_module(
    input clk,
    input [7:0] in,
    input reset,    // Synchronous reset
    output done); //
	parameter S1=0,S2=1,S3=2,S4=3;
    reg [1:0] state,next_state;
    // State transition logic (combinational)
    always @(*) begin
    case (state)
        S1 : next_state=S2;
        S2 : next_state=S3;
        S3 : next_state=in[3]?S1:S4;
        S4 : next_state= in[3]?S1:S4;
    endcase
    end
    // State flip-flops (sequential)
    always @(posedge clk) begin
        if (reset) state<=S4;
        else state<=next_state;
    end
    // Output logic
    assign done=(state==S3);
endmodule
