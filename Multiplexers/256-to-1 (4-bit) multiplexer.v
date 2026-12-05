module top_module( 
    input [1023:0] in,
    input [7:0] sel,
    output [3:0] out 
);
  assign out = in[sel*4 +: 4]; // in[start +: width] syntax. sel*4 starting bit and fixing number of bits upward(4).

endmodule
