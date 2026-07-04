module top_module (
    input clk,
    input resetn,   // synchronous reset
    input in,
    output out);
    reg [2:0] q;
    always @(posedge clk) begin
        if (!resetn) begin
            {out,q}<={4{1'b0}};
        end
        else begin
            {out,q}<={q,in};
        end
    end

endmodule
