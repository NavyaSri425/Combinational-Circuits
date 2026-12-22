module top_module( 
    input [3:0] in,
    output [2:0] out_both,
    output [3:1] out_any,
    output [3:0] out_different );
    assign out_both = in[2:0] & in[3:1];

    // Bitwise OR between in[3:1] and its right neighbors in[2:0]
    assign out_any = in[3:1] | in[2:0];

    // Bitwise XOR between in[3:0] and its left neighbors (wrapping around to in[0])
    assign out_different = in ^ {in[0], in[3:1]};
endmodule
