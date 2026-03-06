`timescale 1ns/1ps

module fpToTorus32_tb();
    //test signals
    logic [31:0] x_in;
    logic [31:0] x_torus32;
    

    fpToTorus32 dut (
        .x_in(x_in),
        .x_torus32(x_torus32)
    );
    
    
    initial begin
        // Test with x = 2.25 in Q15.16 format
        x_in = 32'h00024000;
        #5; //wait for the output to stabilize
        
        $display("Sortie (x_torus32): 0x%08h = %d", x_torus32, x_torus32);
        $display("Attendu:               0x00004000");
        
        $finish;
    end

endmodule
