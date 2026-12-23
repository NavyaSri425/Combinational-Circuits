module top_module ( 
    input clk, 
    input [7:0] d, 
    input [1:0] sel, 
    output [7:0] q 
);
    wire [7:0] p,r,s;
    my_dff8 u1 ( .clk(clk), .d(d), .q(p));
    my_dff8 u2 (.clk(clk) , .d(p), .q(r));
    my_dff8 u3 (.clk(clk) , .d(r), .q(s));
    always @(*) begin
        case(sel)
            2'b00 : q = d;
            2'b01 : q = p;
            2'b10 : q = r;
            2'b11 : q = s;
        endcase
    end
            
endmodule
