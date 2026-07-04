module top_module (
    input clk,
    input reset,      // Synchronous reset
    input data,
    output [3:0] count,
    output counting,
    output done,
    input ack );
	parameter s0=0,s1=1,s2=2,s3=3,s4=4,s5=5,s6=6,s7=7,s8=8,s9=9;
    reg [3:0] state,next_state;
    reg [3:0] delay;
    reg [9:0] q;
    always @(*) begin
        case (state)
            s0: next_state=data?s1:s0;
            s1: next_state=data?s2:s0;
            s2: next_state=data?s2:s3;
            s3: next_state=data?s4:s0;
            s4: next_state=s5;
            s5: next_state=s6;
            s6: next_state=s7;
            s7: next_state=s8;
            s8:	next_state=(delay==3'b000 && q==999)?s9:s8;
            s9: next_state=ack?s0:s9;
            default : next_state=s0;
        endcase
    end
    always @(posedge clk) begin
        if (reset) begin
            state<=s0;
            delay<=0;
            q<=0;
        end
    	else begin 
            state<=next_state;
            if (state==s4 || state==s5 || state==s6 || state==s7) begin
                delay<={delay[2:0],data};
            end
            if (state==s8) begin
                    if (q==999) begin
                        q<=0;
                        if (delay>0) delay<=delay-1'b1;
                    end
                    else begin
                        q<=q+1'b1;
                    end
            end
            else q<=0;
        end
    end
    assign counting=(state==s8);
    assign done=(state==s9);
    assign count=delay;       
endmodule
