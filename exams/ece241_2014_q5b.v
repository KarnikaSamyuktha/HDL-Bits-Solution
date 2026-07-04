module top_module (
    input clk,
    input areset,
    input x,
    output z
); 
    parameter s0=0,s1=1;
    reg state,next_state;
    always @(*) begin
        case (state)
            s0: next_state=x?s1:s0;
            s1: next_state=s1;
        endcase
        end
    always @(posedge clk or posedge areset)
        begin
            if (areset) state<=s0;
            else state<=next_state;
        end
    assign z=(state^x);

endmodule
