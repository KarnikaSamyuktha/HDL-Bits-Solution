module top_module( 
    input [399:0] a, b,
    input cin,
    output cout,
    output [399:0] sum );
    wire [100:0] c;
    assign c[0]=cin;
    assign cout=c[100];
    genvar p;
    generate for ( p=0;p<100;p=p+1)
        begin: BCD_SUM
            bcd_fadd XS(.a(a[p*4+3:p*4]),.b(b[p*4+3:p*4]),.cin(c[p]),.cout(c[p+1]),.sum(sum[p*4+3:p*4]));
        end
    endgenerate
endmodule
