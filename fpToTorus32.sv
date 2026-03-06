module fpToTorus32(
    input [31:0] x_in,
    output logic [31:0] x_torus32
);
    always_comb begin
        x_torus32 <= x_in & 32'b0000_0000_0000_0000_1111_1111_1111_1111;  //est ce qu'on met 1 en bit de signe ?
    end
endmodule