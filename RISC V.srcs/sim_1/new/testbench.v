`timescale 1ns / 1ps

module testbench;
    // Testbench signals
    reg clk;
    reg reset;
    wire [31:0] WriteData;
    wire [31:0] DataAdr;
    wire MemWrite;
    
    // Counter for monitoring execution
    integer cycle_count = 0;
    
    // Instantiate the top module
    top uut (
        .clk(clk),
        .reset(reset),
        .WriteData(WriteData),
        .DataAdr(DataAdr),
        .MemWrite(MemWrite)
    );
    
    // Clock generation (10 ns half period = 50 MHz)
    initial clk = 0;
    always #10 clk = ~clk;
    
    // Cycle counter
    always @(posedge clk) begin
        if (!reset) cycle_count <= cycle_count + 1;
        else cycle_count <= 0;
    end
    
    // Main test sequence
    initial begin
        $display("=== RISC-V Single Cycle Processor Test ===");
        $display("Loading instructions from riscvtest.txt...");
        
        // Initialize signals
        reset = 1;
        
        // Hold reset for sufficient time
        #50;  // Hold reset for 50ns
        
        // Release reset on positive clock edge
        @(posedge clk);
        reset = 0;
        $display("Reset released at time %0t ns", $time);
        
        // Wait one cycle for processor to start
        @(posedge clk);
        $display("Processor execution started at time %0t ns", $time);
        
        // Run for sufficient cycles (adjust based on your program)
        repeat(100) @(posedge clk);
        
        $display("=== Simulation Summary ===");
        $display("Total cycles executed: %0d", cycle_count);
        $display("Simulation completed at time %0t ns", $time);
        
        $finish;
    end
    
    // Monitor memory writes with better formatting
    always @(posedge clk) begin
        if (MemWrite && !reset && WriteData !== 32'hxxxxxxxx && DataAdr !== 32'hxxxxxxxx) begin
            $display("Cycle %3d: STORE - Addr: 0x%08h <- Data: 0x%08h", 
                     cycle_count, DataAdr, WriteData);
        end
    end
    
    // Comprehensive X-value monitoring with detailed reporting
    always @(posedge clk) begin
        if (!reset) begin
            // Check WriteData
            if (^WriteData === 1'bx) begin
                $display("ERROR: WriteData = 'x' at cycle %0d (time %0t)", 
                         cycle_count, $time);
            end
            
            // Check DataAdr
            if (^DataAdr === 1'bx) begin
                $display("ERROR: DataAdr = 'x' at cycle %0d (time %0t)", 
                         cycle_count, $time);
            end
            
            // Check MemWrite
            if (MemWrite === 1'bx) begin
                $display("ERROR: MemWrite = 'x' at cycle %0d (time %0t)", 
                         cycle_count, $time);
            end
        end
    end
    
    // Enhanced timeout with better messaging
    initial begin
        #200000; // 200 microseconds
        $display("WARNING: Simulation timeout reached at %0t ns", $time);
        $display("Consider checking for infinite loops or increasing timeout");
        $finish;
    end
    
    // Waveform generation
    initial begin
        $dumpfile("riscv_test.vcd");
        $dumpvars(0, testbench);
        
        // If you want to see internal processor signals, add:
        // $dumpvars(1, uut);  // Dumps all signals one level deep in uut
    end
    
    // Optional: Add specific success/failure detection
    // Modify these addresses and values based on your test program
    always @(posedge clk) begin
        if (MemWrite && !reset) begin
            case (DataAdr)
                32'h00000100: begin // Test success indicator address
                    if (WriteData == 32'h0000000A) begin
                        $display("SUCCESS: Test passed! Final result = %0d", WriteData);
                        #50;
                        $finish;
                    end
                end
                32'h00000104: begin // Test failure indicator address
                    $display("FAILURE: Test failed with code 0x%08h", WriteData);
                    #50;
                    $finish;
                end
                default: begin
                    // Normal memory write - no action needed
                end
            endcase
        end
    end
    
    // Debug: Show reset state clearly
    always @(reset) begin
        if (reset)
            $display("RESET ASSERTED at time %0t", $time);
        else
            $display("RESET RELEASED at time %0t", $time);
    end
    
endmodule