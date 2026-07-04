module top_module (
    input clk,
    input reset,   // Synchronous active-high reset
    input w,
    output z
);
    parameter s0=0,s1=1,s2=2,s3=3,s4=4,s5=5;
    reg [2:0] state,next_state;
    always @(*) begin
        case (state)
            s0: next_state=~w?s0:s1;
            s1: next_state=~w?s3:s2;
            s2: next_state=~w?s3:s4;
            s3: next_state=~w?s0:s5;
            s4: next_state=~w?s3:s4;
            s5: next_state=~w?s3:s2;
            default: next_state=s0;
        endcase
    end
    always @(posedge clk) begin
        if (reset) state<=s0;
    	else state<=next_state;
    end
    assign z=(state==s4 || state==s5);

endmodule
