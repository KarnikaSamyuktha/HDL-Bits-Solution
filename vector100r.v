module top_module( 
    input [99:0] in,
    output [99:0] out
);
    integer i;
    always @(*)
    begin 
        for (i=0;i<50;i=i+1)
            begin
            out[i]=in[99-i];
        	out[99-i]=in[i];
            end
    end    
endmodule
