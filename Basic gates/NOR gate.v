module top_module (
    input in1,
    input in2,
    output out
);
  assign out = ~ (in1 | in2);   //OR + NOT = NOR gate
endmodule
