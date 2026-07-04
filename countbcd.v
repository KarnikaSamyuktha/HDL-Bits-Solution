module top_module (
    input clk,
    input reset,   // Synchronous active-high reset
    output [3:1] ena,
    output [15:0] q);
    assign ena[1]=(q[3:0]==4'b1001);
    assign ena[2]=(q[7:4]==4'b1001 && q[3:0]==4'b1001);
    assign ena[3]=(q[11:8]==4'b1001 && q[7:4]==4'b1001 && q[3:0]==4'b1001);
    always @(posedge clk)
        begin
            if (reset) q<=0;
            else begin
            q[3:0]<=(q[3:0]==4'b1001)?4'b0:(q[3:0]+4'b0001);
            if (ena[1]==1) begin
                q[7:4]<=(q[7:4]==4'b1001)?4'b0:(q[7:4]+4'b0001);
            end
            if (ena[2]==1) begin
                q[11:8]<=(q[11:8]==4'b1001)?4'b0:(q[11:8]+4'b0001);
            end
            if (ena[3]==1) begin
                q[15:12]<=(q[15:12]==4'b1001)?4'b0:(q[15:12]+4'b0001);
            end
            end
        end
endmodule
