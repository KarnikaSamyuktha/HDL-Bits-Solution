module top_module (
    input clk,
    input [2:0] y,
    input x,
    output Y0,
    output z
);
    assign z=(y==3 || y==4);
    assign Y0=((y[2]|y[0])^x);

endmodule
