# File: constraints.sdc
# Timing constraints for the variable-sequence detector

# Define main clock (100 MHz = 10 ns)
create_clock -period 10.0 [get_ports clk]

# Reset is asynchronous, exclude from timing analysis
set_false_path -from [get_ports rst_n]

# Input delays (example: 2 ns relative to clk)
set_input_delay  2.0 -clock clk [get_ports din]
set_input_delay  2.0 -clock clk [get_ports seq_len]
set_input_delay  2.0 -clock clk [get_ports seq_bits[*]]

# Output delay (example: 2 ns relative to clk)
set_output_delay 2.0 -clock clk [get_ports detected]
