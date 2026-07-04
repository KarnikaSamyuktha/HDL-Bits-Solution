module top_module(
    input clk,
    input reset,    // Synchronous reset
    input in,
    output disc,
    output flag,
    output err);
    parameter S0=0,S1=1,S2=2,S3=3,S4=4,S5=5,S6=6,Disc=7,Flag=8,Err=9;
    reg [3:0] state, next_state;
    always @(*) begin
        case (state)
            S0: next_state=in?S1:S0;
            S1: next_state=in?S2:S0;
            S2: next_state=in?S3:S0;
            S3: next_state=in?S4:S0;
            S4: next_state=in?S5:S0;
            S5: next_state=in?S6:Disc;
            S6: next_state=in?Err:Flag;
            Disc: next_state=in?S1:S0;
            Flag: next_state=in?S1:S0;
            Err: next_state=in?Err:S0;
        endcase
    end
    always @(posedge clk) begin
        if (reset) state<=S0;
    	else state<=next_state;
    end
    assign disc=(state==Disc);
    assign flag=(state==Flag);
    assign err=(state==Err);
endmodule
