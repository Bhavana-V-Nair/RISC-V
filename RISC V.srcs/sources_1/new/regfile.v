`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.08.2025 11:44:26
// Design Name: 
// Module Name: regfile
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module regfile (
    input wire clk,
    input wire we3,
    input wire [4:0] a1, a2, a3, // 5-bit addresses (register file has 32 registers)
    input wire [31:0] wd3,
    output wire [31:0] rd1, rd2
);
    reg [31:0] rf [31:0]; // 32 registers of 32-bit width
    
    // Initialize register file - FIXED VERSION
    initial begin
        // Method 1: Initialize all registers to zero (RECOMMENDED)
        for (integer i = 0; i < 32; i = i + 1) begin
            rf[i] = 32'h00000000;
        end
        $display("Register file initialized: All registers set to 0");
        
        // Method 2: If you want to load from file, ensure it exists and has valid values
        // Uncomment the lines below ONLY if you have a proper riscreg.txt file
        /*
        if ($test$plusargs("REGFILE")) begin
            $readmemh("riscreg.txt", rf);
            $display("Register values loaded from riscreg.txt");
        end
        */
    end
    
    // Write to the register file on the rising edge of the clock
    always @(posedge clk) begin
        if (we3 && a3 != 5'b0) begin // Register 0 is hardwired to 0
            rf[a3] <= wd3;
            $display("Register Write: R%0d <= 0x%08h", a3, wd3);
        end
    end
    
    // Read registers combinationally
    assign rd1 = (a1 != 0) ? rf[a1] : 32'b0;
    assign rd2 = (a2 != 0) ? rf[a2] : 32'b0;
    
    // Debugging Display - Modified to be less verbose
    always @(*) begin
        if (a1 != 0 || a2 != 0) // Only display when actually reading non-zero registers
            $display("Time: %0t | Read: a1=%0d (rd1=%08h), a2=%0d (rd2=%08h)",
                     $time, a1, rd1, a2, rd2);
    end
    
endmodule