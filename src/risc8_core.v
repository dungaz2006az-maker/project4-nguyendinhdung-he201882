`timescale 1ns/1ps
module risc8_core (
    input wire clk,
    input wire rst_n,
    output wire [7:0] pc_out,
    input wire [15:0] insn,
    output wire [7:0] mem_addr,
    output wire [7:0] mem_wdata,
    input wire [7:0] mem_rdata,
    output wire mem_we
);
reg [7:0] pc;
assign pc_out = pc;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        pc <= 8'h00;
    else
        pc <= pc + 8'h01;
end

wire [3:0] op = insn[15:12];
wire [2:0] rd = insn[11:9];
wire [2:0] rs1 = insn[8:6];
wire [7:0] imm = insn[7:0];

wire [7:0] rdata_a, rdata_b;
wire [7:0] alu_y;

regfile u_regfile (
    .clk(clk),
    .rst_n(rst_n),
    .we(op == 4'h1 || op == 4'h2 || op == 4'h3 || op == 4'h4 || op == 4'h5 || op == 4'h8 || op == 4'h9),
    .waddr(rd),
    .wdata(alu_y),
    .raddr_a(rs1),
    .rdata_a(rdata_a),
    .raddr_b(rd),
    .rdata_b(rdata_b)
);

alu u_alu (
    .op(op),
    .a(rdata_a),
    .b(imm),
    .y(alu_y)
);

assign mem_addr = imm;
assign mem_wdata = rdata_a;
assign mem_we = (op == 4'hA);
endmodule
