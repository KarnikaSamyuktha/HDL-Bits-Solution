module top_module ( 
    input [15:0] a, b,
    input cin,
    output cout,
    output [15:0] sum );
    wire [4:0] ct;
    assign ct[0]=cin;
    assign cout=ct[4];
    genvar p;
    generate for (p=0;p<4;p=p+1)
        begin : BCD
            bcd_fadd BB(.a(a[p*4+3:p*4]),.b(b[p*4+3:p*4]),.cin(ct[p]),.cout(ct[p+1]),.sum(sum[p*4+3:p*4]));
        end
    endgenerate
endmodule
