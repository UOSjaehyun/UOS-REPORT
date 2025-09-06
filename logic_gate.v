`timescale 1ns / 1ps

module logic_gate(a, b, x, y, z, p, q);

input a, b;

output x, y, z, p, q; 

assign x = a & b;
assign y = a | b;
assign z = a ^ b;
assign p = ~(a | b);
assign q = ~(a & b);

endmodule
