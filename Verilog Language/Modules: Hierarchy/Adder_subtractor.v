module top_module(
    input [31:0] a,
    input [31:0] b,
    input sub,
    output [31:0] sum
);
    wire [31:0] p;
    assign p = sub ? ~b :b ;//when sub is high it should select ~b otherwise it select b.
    wire c;
    add16 add1(
        .a(a[15:0]),
        .b(p[15:0]),
        .cin(sub),
        .sum(sum[15:0]),
        .cout(c));
    add16 add2(
        .a(a[31:16]),
        .b(p[31:16]),
        .cin(c),
        .sum(sum[31:16]),
        .cout());
    
endmodule
