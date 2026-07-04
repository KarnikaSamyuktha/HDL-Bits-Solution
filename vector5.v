module top_module (
    input a, b, c,d, e,
    output [24:0] out );//
    wire [4:0] A,B,C,D,E,S;
    wire [24:0] X;
    assign A={5{a}};
    assign B={5{b}};
    assign C={5{c}};
    assign D={5{d}};
    assign E={5{e}};
    assign S={a,b,c,d,e};
    assign X={5{S}};
    assign out=X~^{A,B,C,D,E};
    // The output is XNOR of two vectors created by 
    // concatenating and replicating the five inputs.
    // assign out = ~{ ... } ^ { ... };

endmodule
