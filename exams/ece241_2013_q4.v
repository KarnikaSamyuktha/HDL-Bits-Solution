module top_module (
    input clk,
    input reset,
    input [3:1] s,
    output fr3,
    output fr2,
    output fr1,
    output dfr
); 
    parameter s1low=0,rising12=1,falling21=2,rising23=3,falling32=4,s3up=5;
    reg [2:0] state,next_state;
    
    always @(*) begin
        case (state)
            s1low : begin
                if (s==3'b001) next_state=rising12;
                else if (s==3'b000) next_state=s1low;
            end
            rising12: begin
                if (s==3'b001) next_state=rising12;
                else if (s==3'b011) next_state=rising23;
                else if (s==3'b000) next_state=s1low;
            end
            falling21: begin
                if (s==3'b001) next_state=falling21;
                else if (s==3'b011) next_state=rising23;
                else if (s==3'b000) next_state=s1low;
            end
            rising23: begin
                if (s==3'b111) next_state=s3up;
                else if (s==3'b011) next_state=rising23;
                else if (s==3'b001) next_state=falling21;
            end
            falling32: begin
                if (s==3'b011) next_state=falling32;
                else if (s==3'b111) next_state=s3up;
                else if (s==3'b001) next_state=falling21;
            end
            s3up: begin
                if (s==3'b111) next_state=s3up;
                else if (s==3'b011) next_state= falling32;
            end
        endcase
    end
    always @(posedge clk) begin
        if (reset) state<=s1low;
        else state<=next_state;
    end
    assign fr1= (state==s1low)||(state==falling21)||(state==falling32)||(state==rising12)||(state==rising23);
    assign fr2= (state==s1low)||(state==falling21)||(state==rising12);
    assign fr3= (state==s1low);
    assign dfr=(state==s1low)||(state==falling21)||(state==falling32);
                 

endmodule
