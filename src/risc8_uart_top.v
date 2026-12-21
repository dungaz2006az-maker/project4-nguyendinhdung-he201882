`timescale 1ns/1ps
module risc8_uart_top (
    input wire clk,
    input wire rst_n,
    input wire uart_rx,
    output wire uart_tx,
    output wire halted
);
wire [7:0] pc;
wire [15:0] insn;
wire [7:0] mem_addr;
wire [7:0] mem_wdata;
wire [7:0] mem_rdata;
wire mem_we;

prog_rom u_rom (
    .addr(pc),
    .insn(insn)
);

risc8_core u_core (
    .clk(clk),
    .rst_n(rst_n),
    .pc_out(pc),
    .insn(insn),
    .mem_addr(mem_addr),
    .mem_wdata(mem_wdata),
    .mem_rdata(mem_rdata),
    .mem_we(mem_we)
);

data_ram u_ram (
    .clk(clk),
    .we(mem_we && (mem_addr >= 8'h00 && mem_addr <= 8'h0F)),
    .addr(mem_addr[3:0]),
    .wdata(mem_wdata),
    .rdata(mem_rdata)
);

uart_tx #(.CLKS_PER_BIT(1736)) u_uart_tx (
    .clk(clk),
    .rst_n(rst_n),
    .start(mem_we && (mem_addr == 8'hF0)),
    .data(mem_wdata),
    .tx(uart_tx),
    .busy()
);

assign halted = 1'b0;
endmodule
