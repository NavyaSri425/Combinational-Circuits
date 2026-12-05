module top_module (input x, input y, output z);
   wire p,q;
    A IA1(.x(x), .y(y), .z(p));
    B IA2(.x(x), .y(y), .z(q));
    assign z= (p & q) ^ (p | q);
endmodule
//submodules of A and B
module A (input x, input y, output z);
    assign z = (x ^ y) & x;
endmodule
module B (input x, input y, output z);
    assign z = !(x ^ y);
endmodule
