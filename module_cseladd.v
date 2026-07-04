module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);
    wire [15:0] su1,su2;
    wire c1,cout1,cout2;
    add16 take1(a[15:0],b[15:0],0,sum[15:0],c1);
    add16 take2(a[31:16],b[31:16],0,su1,cout1);
    add16 take3(a[31:16],b[31:16],1,su2,cout2);
    assign sum[31:16]=(c1==1'b1)?su2:su1;
endmodule
