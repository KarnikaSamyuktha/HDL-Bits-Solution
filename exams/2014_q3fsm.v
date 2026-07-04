module top_module (
    input clk,
    input reset,   // Synchronous reset
    input s,
    input w,
    output z
);
    parameter r=0,fail=1,pass=2,s1=3,s0=4,s11=5,s10_01=6,s00=7;
    reg [2:0] state,next_state;
    always @(*) begin
        case (state)
            r: next_state=s?fail:r;
            fail,pass: next_state=w?s1:s0;
            s1: next_state=w?s11:s10_01;
            s0: next_state=w?s10_01:s00;
            s11: next_state=w?fail:pass;
            s10_01: next_state=w?pass:fail;
            s00: next_state=fail;
            default: next_state=r;
        endcase
    end
    always @(posedge clk) begin
        if (reset) state<=r;
        else state<=next_state;
    end
    assign z=(state==pass);

endmodule
