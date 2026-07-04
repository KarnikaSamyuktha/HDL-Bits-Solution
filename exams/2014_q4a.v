module top_module (
    input clk,
    input w, R, E, L,
    output Q
);
    reg I;
    assign I=(E==1)?w:Q;
    always @(posedge clk) begin
        Q<=(L==1)?R:I;
    end
endmodule
