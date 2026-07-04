module top_module(
    input clk,
    input [7:0] in,
    input reset,    // Synchronous reset
    output [23:0] out_bytes,
    output done); //
	parameter S1=0,S2=1,S3=2,S4=3;
    reg[1:0] state,next_state;
    reg [23:0] shift_reg;
    // FSM from fsm_ps2
    always @(*) begin
        case (state)
            S1: next_state=S2;
            S2: next_state=S3;
            S3: next_state=in[3]?S1:S4;
            S4: next_state=in[3]?S1:S4;
        endcase
    end
    always @(posedge clk) begin
        if (reset) state<=S4;
        else begin
            state<=next_state;
            shift_reg<={shift_reg[15:0],in};
        end
    end
    // New: Datapath to store incoming bytes.
    assign done=(state==S3);
    assign out_bytes=shift_reg;
        
endmodule
