`timescale 1ns/1ps
module tb_risc8_uart;
    reg clk = 0;
    reg rst_n = 0;
    wire uart_tx;

    risc8_uart_top u_dut (
        .clk(clk),
        .rst_n(rst_n),
        .uart_rx(1'b1),
        .uart_tx(uart_tx),
        .halted()
    );

    always #5 clk = ~clk; // 100MHz clock

    initial begin
        $dumpfile("sim/tb_risc8_uart.vcd");
        $dumpvars(0, tb_risc8_uart);

        #20 rst_n = 1'b1;
        #1000;
        $finish;
    end
endmodule
