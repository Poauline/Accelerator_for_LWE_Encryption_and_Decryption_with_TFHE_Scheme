module fpToTorus32(
    input [31:0] error,
    input clock,
    output logic [31:0] error_torus32
);
    always_ff @(posedge clock) begin
        //mask to keep decimals 
        error_torus32 <= error & 32'b1000_0000_0000_0000_1111_1111_1111_1111; 
    end
endmodule