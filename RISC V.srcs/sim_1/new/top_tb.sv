`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.03.2025 16:18:19
// Design Name: 
// Module Name: top_tb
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


`timescale 1ns / 1ps

module top_tb;

    // Testbench Signals
    logic clk;
    logic reset;
    logic [31:0] WriteData;
    logic [31:0] DataAdr;
    logic MemWrite;

    // Instantiate the DUT (Device Under Test)
    top uut (
        .clk(clk),
        .reset(reset),
        .WriteData(WriteData),
        .DataAdr(DataAdr),
        .MemWrite(MemWrite)
    );

    // Clock Generation (50MHz clock → 20ns period)
    always #10 clk = ~clk;

    // Test Sequence
    initial begin
        // Initialize clock and reset
        clk = 0;
        reset = 1;
        #20;
        
        // Deassert reset after 20ns
        reset = 0;
        #100;

        // Run simulation for 500ns
        #500;
        
        // Stop Simulation
        $finish;
    end

    // Monitor Outputs
   
endmodule

