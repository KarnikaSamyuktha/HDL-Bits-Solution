module top_module ( input clk, input d, output q );
    wire q1,q2;
    my_dff call1(clk,d,q1);
    my_dff call2(clk,q1,q2);
    my_dff call3(clk,q2,q);
endmodule
