`default_nettype none
module top_module(
    input a,
    input b,
    input c,
    input d,
    output out,
    output out_n   ); 
    wire p;
    wire q;
    wire z;
    assign p = a & b;
    assign q = c & d;
    assign z = p | q;
    assign out=z;
    assign out_n = !z;

endmodule
