`timescale 1ns / 1ps


module mux2 #(parameter WIDTH = 32) // Default width: 8 bits
(
 input [WIDTH-1:0] d0, d1, // Two data inputs
 input s, // Select signal
 output wire [WIDTH-1:0] y // Output
);

 assign y = s ? d1 : d0; // If s=1, y=d1; otherwise, y=d0
endmodule