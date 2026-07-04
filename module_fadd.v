module top_module (
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);//
    wire [15:0] s1,s2;
    wire c1,cout;
    add16 take1(a[15:0],b[15:0],0,s1,c1);
    add16 take2(a[31:16],b[31:16],c1,s2,cout);
    assign sum={s2,s1};
endmodule

module add1 ( input a, input b, input cin,   output sum, output cout );
	assign sum=a^b^cin;
    assign cout= (a&b)|(b&cin)|(cin&a);
// Full adder module here
endmodule
