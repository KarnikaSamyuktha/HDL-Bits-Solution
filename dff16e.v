module top_module (
    input clk,
    input resetn,
    input [1:0] byteena,
    input [15:0] d,
    output [15:0] q
);
    integer i;
    always @(posedge clk)
        begin
            if (resetn==0) q=16'b0;
            else begin
                for (i=0;i<8;i=i+1)
                    begin
                        if (byteena[0]==1) q[i]<=d[i];
                        if (byteena[1]==1) q[i+8]<=d[i+8];
                    end
            end
        end
endmodule
