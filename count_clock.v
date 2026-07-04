module top_module(
    input clk,
    input reset,
    input ena,
    output pm,
    output [7:0] hh,
    output [7:0] mm,
    output [7:0] ss); 
    always @(posedge clk) begin
        if (reset) begin
            hh<=8'h12;
            mm<=8'h0;
            ss<=8'h0;
            pm<=1'b0;
        end
        else if (ena)begin
            ss[3:0]<=(ss[3:0]==4'b1001)?4'b0:(ss[3:0]+4'b0001);
            if (ss[3:0]==4'b1001) begin
                ss[7:4]<=(ss[7:4]==4'b0101)?4'b0:(ss[7:4]+4'b0001);
            end
            if (ss[7:4]==4'b0101 && ss[3:0]==4'b1001) begin
                mm[3:0]<=(mm[3:0]==4'b1001)?4'b0:(mm[3:0]+4'b0001);
            end
            if (mm[3:0]==4'b1001 && ss[7:4]==4'b0101 && ss[3:0]==4'b1001) begin
                mm[7:4]<=(mm[7:4]==4'b0101)?4'b0:(mm[7:4]+4'b0001);
            end
            if (mm[7:4]==4'b0101 && mm[3:0]==4'b1001 && ss[7:4]==4'b0101 && ss[3:0]==4'b1001) begin
                if (hh==8'h11) begin
                    pm<=~pm;
                end
                if (hh==8'h12) begin
                    hh<=8'h1;
                end
                else if (hh[3:0]==4'b1001) begin
                    hh[3:0]<=4'b0;
                    hh[7:4]<=hh[7:4]+4'b0001;
                end
                else
                    hh[3:0]<=hh[3:0]+4'b0001;
        	end
    	end
        end
endmodule
