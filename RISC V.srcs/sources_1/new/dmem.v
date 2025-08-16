`timescale 1ns / 1ps

module dmem(
    input        clk,
    input        we,
    input  [31:0] a,
    input  [31:0] wd,
    output [31:0] rd
);
    reg [31:0] RAM [0:63];

    // Read operation (combinational)
    assign rd = RAM[a[31:2]]; // word aligned

    // Write operation (synchronous)
    always @(posedge clk) begin
        if (we)
            RAM[a[31:2]] <= wd;
    end
endmodule

