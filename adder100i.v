module top_module( 
    input [99:0] a, b,
    input cin,
    output [99:0] cout,
    output [99:0] sum );
    genvar p;
    generate for (p=0;p<100;p=p+1)
        begin : FA
            if (p==0)
                begin
                    assign sum[p]=a[p]^b[p]^cin;
                    assign cout[p]=(a[p]&b[p])|(b[p]&cin)|(a[p]&cin);
                end
            else begin
                assign sum[p]=a[p]^b[p]^cout[p-1];
                assign cout[p]=(a[p]&b[p])|(b[p]&cout[p-1])|(a[p]&cout[p-1]);
        	end
        end
        endgenerate
endmodule
