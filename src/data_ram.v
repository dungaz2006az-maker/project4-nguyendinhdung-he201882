`timescale 1ns/1ps
module data_ram (
    input wire clk,
    input wire we,
    input wire [3:0] addr,
    input wire [7:0] wdata,
    output wire [7:0] rdata
);
reg [7:0] mem [0:15];
always @(posedge clk) begin
    if (we)
        mem[addr] <= wdata;
end
assign rdata = mem[addr];
endmodule
