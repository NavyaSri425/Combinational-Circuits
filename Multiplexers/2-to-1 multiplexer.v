module top_module( 
    input a, b, sel,
    output out ); 
  wire and1   ;
  wire and2   ;
  wire inv_sel;
  assign inv_sel = ~sel       ;
  assign and1    = inv_sel & a;
  assign and2    = sel & b    ;
  assign out     = and1 | and2;

endmodule
