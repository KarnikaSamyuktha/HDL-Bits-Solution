module top_module (
    input in1,
    input in2,
    input in3,
    output out);
    wire t1;
    xnor G1(t1,in1,in2);
    xor G2(out,t1,in3);

endmodule
