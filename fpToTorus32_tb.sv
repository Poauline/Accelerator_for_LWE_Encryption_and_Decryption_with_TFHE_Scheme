`timescale 1ns/1ps

module fpToTorus32_tb();
    //test signals
    logic [31:0] error;
    logic clock;
    logic [31:0] error_torus32;
    

    fpToTorus dut (
        .error(error),
        .clock(clock),
        .error_torus32(error_torus32)
    );
    
    
    initial begin
        clock = 0;
        forever #10 clock = ~clock;  // period = 20ns
    end
    
    
    initial begin
        // Test with x = 2.25 in Q15.16 format
        error = 32'h00024000;
        @(posedge clock);
        #5; //wait for the output to stabilize
        
        //print
        $display("Sortie (error_torus32): 0x%08h = %d", error_torus32, error_torus32);
        $display("Attendu:               0x00004000");
        
        $finish;
    end

endmodule
