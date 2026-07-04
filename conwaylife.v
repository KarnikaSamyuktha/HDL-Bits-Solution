module top_module(
    input clk,
    input load,
    input [255:0] data,
    output [255:0] q ); 
    reg [255:0] next_q;
    int r_up,r_down,c_left,c_right;
    reg[3:0] alive;
    always @(*) begin
        for (int r=0;r<16;r++) begin
            for (int c=0;c<16;c++) begin
                
                 r_up =(r==0)?15:r-1;
                 r_down=(r==15)?0:r+1;
                 c_left=(c==15)?0:c+1;
                 c_right=(c==0)?15:c-1;
                
                alive = q[r_up*16 + c_left] + q[r_up*16 + c] + q[r_up*16 + c_right] + q[r*16 + c_left] + q[r*16 + c_right] + q[r_down*16 + c_left] + q[r_down*16 + c] + q[r_down*16 + c_right];
                case (alive) 
                    3'b010: next_q[r*16+c]=q[r*16+c];
                    3'b011: next_q[r*16+c]=1;
                    default: next_q[r*16+c]=0;
                endcase
            end
        end
    end
    always @(posedge clk) begin
        if (load) begin
            q<=data;
        end
        else begin
            q<=next_q;
        end
    end
endmodule
