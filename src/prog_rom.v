`timescale 1ns/1ps
module prog_rom (
    input wire [7:0] addr,
    output reg [15:0] insn
);
always @(*) begin
    case (addr)
        8'h00: insn = 16'h814F; // LDI r1, 'O'
        8'h01: insn = 16'h824B; // LDI r2, 'K'
        8'h02: insn = 16'h8321; // LDI r3, '!'
        8'h03: insn = 16'h840D; // LDI r4, '\r'
        8'h04: insn = 16'h850A; // LDI r5, '\n'
        default: insn = 16'h0000; // NOP
    endcase
end
endmodule
