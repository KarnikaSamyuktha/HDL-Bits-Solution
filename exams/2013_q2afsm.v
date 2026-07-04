module top_module (
    input clk,
    input resetn,    // active-low synchronous reset
    input [3:1] r,   // request
    output [3:1] g   // grant
); 
    parameter s0=0,s1=1,s2=2,s3=3;
    reg [1:0] state, next_state;
    always @(*) begin
        case (state)
            s0: next_state=r?((r[1]==1)?s1:((r[2]==1)?s2:s3)):s0;
            s1: next_state=r[1]?s1:s0;
            s2: next_state=r[2]?s2:s0;
            s3: next_state=r[3]?s3:s0;
            default : next_state=s0;
        endcase
    end
    always @(posedge clk) begin
        if (!resetn) state<=s0;
        else state<=next_state;
    end
    
    assign g[1]=(state==s1);
    assign g[2]=(state==s2);
    assign g[3]=(state==s3);
            

endmodule
