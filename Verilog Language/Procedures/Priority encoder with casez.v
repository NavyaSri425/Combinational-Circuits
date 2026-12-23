module top_module (
    input [7:0] in,
    output reg [2:0] pos );
    always @(*) begin
        case(1)
            in[0] : pos= 3'b000;
            in[1] :pos =3'b001;
            in[2] :pos =3'b010;
            in[3] :pos=3'b011;
            in[4] : pos=3'b100;
            in[5] : pos =3'b101;
            in[6] :pos=3'b110;
            in[7]:pos=3'b111;
            default :pos = 3'b000;
        endcase
    end
    

endmodule
