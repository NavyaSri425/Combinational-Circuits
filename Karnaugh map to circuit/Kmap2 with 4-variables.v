module top_module(
    input a,
    input b,
    input c,
    input d,
    output out  ); 
    assign out = (~c & ~b) | (c & d & a) | (~d & ~a) | (c & ~a &b);

endmodule
