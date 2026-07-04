module top_module( 
    input [2:0] a, b,
    input cin,
    output [2:0] cout,
    output [2:0] sum );
    genvar p;
    generate for (p=0;p<3;p=p+1)
        begin : FA_3
            if (p==0) begin 
                assign sum[p]= a[p] ^b[p] ^cin;
                assign cout[p] = (a[p]&b[p]) |(b[p]&cin)|(a[p]&cin);
            end
            else begin
                assign sum[p]= a[p] ^b[p] ^cout[p-1];
                assign cout[p] = (a[p]&b[p])|(b[p]&cout[p-1])|(a[p]&cout[p-1]);
            end
        end
    endgenerate
endmodule
