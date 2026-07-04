// Note the Verilog-1995 module declaration syntax here:
module top_module(clk, reset, in, out);
    input clk;
    input reset;    // Synchronous reset to state B
    input in;
    output out;//  
    reg out;

    parameter B=1,A=0;// Fill in state name declarations

    reg present_state, next_state;

    always @(posedge clk) begin
        if (reset) begin  
            present_state=B;// Fill in reset logic
        end else begin
            case (present_state)
                B: next_state=in?B:A;
                A: next_state=in?A:B;// Fill in state transition logic
            endcase

            // State flip-flops
            present_state = next_state;   
        end
        case (present_state)
                B: out=1;
                A: out=0;// Fill in output logic
            endcase
    end

endmodule
