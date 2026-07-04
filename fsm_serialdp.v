module top_module(
    input clk,
    input in,
    input reset,    // Synchronous reset
    output [7:0] out_byte,
    output done
); //
	parameter S0=0,S1=1,S2=2,S3=3,S4=4;
    reg [2:0] state, next_state;
   	integer count=0;
    reg paritybit;
    wire pcheck;
    // Modify FSM and datapath from Fsm_serialdata
    always @(*) begin
        case (state)
            S0: next_state=in?S0:S1;
            S1: next_state=S2;
            S2: next_state=(count==9)?(in?S3:S4):S2;
            S3: next_state=in?S0:S1;
            S4: next_state=in?S0:S4;
        endcase
    end
    always @(posedge clk) begin
        if (reset) begin
            state<=S0;
            count<=0;
        end
    	else begin
            state<=next_state;
            if (next_state==S2) begin
                count<=count+1;
                if (count<8) out_byte<={in,out_byte[7:1]};
                else paritybit<=in;
            end
            else count<=0;
        end
    end      
    // New: Add parity checking.         
    parity paritychk(.clk(clk),.reset(reset || (next_state == S1)),.in(in && (next_state==S2)),.odd(pcheck));
    assign done = (state==S3 && pcheck==1);

endmodule

/*module parity (
    input clk,
    input reset,
    input in,
    output reg odd);

    always @(posedge clk)
        if (reset) odd <= 0;
        else if (in) odd <= ~odd;

endmodule*/

