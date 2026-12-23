module top_module ( 
    input p1a, p1b, p1c, p1d, p1e, p1f,
    output p1y,
    input p2a, p2b, p2c, p2d,
    output p2y );
    wire p,q;
    assign p = p2a & p2b;
    assign q = p2c & p2d;
    assign p2y = p | q;
    wire r,s;
    assign r = p1c & p1b & p1a;
    assign s = p1e & p1f & p1d;
    assign p1y = r | s; 

endmodule
