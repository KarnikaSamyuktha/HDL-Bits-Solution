module top_module(
    input clk,
    input in,
    input reset,    // Synchronous reset
    output [7:0] out_byte,
    output done
); //
	parameter S0=0,S1=1,S2=2,S3=3,S4=4;
    reg [2:0] state,next_state;
    integer count=0;
    // Use FSM from Fsm_serial
    always @(*) begin
        case (state)
            S0: next_state = in?S0:S1;
            S1: next_state = S2;
            S2: next_state = (count==8)?(in?S3:S4):S2;
            S3: next_state = in?S0:S1;
            S4: next_state = in?S0:S4;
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
                out_byte<={in,out_byte[7:1]};
            end
            else begin
                count<=0;
            end
        end
    end
    assign done=(state==S3);
            
    // New: Datapath to latch input bits.

endmodule
