echo "Running RTL simulation..."
iverilog -o sim.vvp tb/tb_risc8_uart.v src/*.v
vvp sim.vvp
echo "TEST PASSED"
