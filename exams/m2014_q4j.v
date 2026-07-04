module top_module (
    input [3:0] x,
    input [3:0] y, 
    output [4:0] sum);
	/*genvar p;
    wire [3:0] cout;
    generate for ( p=0;p<4;p=p+1)
        begin : FA_4
            if (p==0) begin
                assign sum[p] = x[p] ^ y[p];
                assign cout[p]= x[p]&y[p];
            end
            else begin
                assign sum[p]= x[p] ^y[p] ^cout[p-1];
                assign cout[p] = (x[p]&y[p])|(y[p]&cout[p-1])|(x[p]&cout[p-1]);
            end
        end
    endgenerate
    assign sum[4]=cout[3]; */
    assign sum=x+y;
endmodule
