module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);
    wire w;
    wire [15:0] sum1,sum2;
    add16 add1 (
        .a (a[15:0]),
        .b (b[15:0]),
        .cin(1'b0),
        .sum(sum[15:0]),
        .cout(w));
    
    add16 add2 (
        .a(a[31:16]),
        .b(b[31:16]),
        .cin(1'b0),
        .sum(sum1),
        .cout());
    
    add16 add3 ( 
        .a(a[31:16]),
        .b(b[31:16]),
        .cin(1'b1),
        .sum(sum2),
        .cout());
    
    assign sum [31:16] = w ? sum2 :sum1;  //mux

endmodule
