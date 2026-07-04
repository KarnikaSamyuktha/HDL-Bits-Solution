module top_module( 
    input [1023:0] in,
    input [7:0] sel,
    output [3:0] out );
    //assign out=in[sel*4 +:4];
    always @(*) begin
        out[0]=in[sel*4];
        out[1]=in[sel*4 +1];
        out[2]=in[sel*4+2];
        out[3]=in[sel*4 + 3]; 
    end
endmodule
