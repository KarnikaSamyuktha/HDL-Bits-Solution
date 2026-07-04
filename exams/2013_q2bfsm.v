module top_module (
    input clk,
    input resetn,    // active-low synchronous reset
    input x,
    input y,
    output f,
    output g
); 
    parameter s0=0,s1=1,s2=2,s3=3,s4=4,s5=5,s6=6,s7=7,s8=8;
    reg [3:0] state,next_state;
    always @(*) begin
        case(state)
            s0: next_state=resetn?s1:s0;
            s1: next_state=s2;
            s2: next_state=x?s3:s2;
            s3: next_state=x?s3:s4;
            s4: next_state=x?s5:s2;
            s5: next_state=y?s8:s6;
            s6: next_state=y?s8:s7;
            s7: next_state=s7;
            s8: next_state=s8;
            default: next_state=s0;
        endcase
    end
    always @(posedge clk) begin
        if (!resetn) state<=s0;
    	else state<=next_state;
    end
    assign f=(state==s1);
    assign g=(state==s5 || state==s6 || state==s8);
endmodule
