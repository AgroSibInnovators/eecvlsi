# File: run_sim.tcl
# ModelSim/Questa TCL script for seq_detector_var

# Create library
vlib work

# Compile design and testbench
vlog seq_detector_var.v tb_seq_detector_var.v

# Run simulation in command-line mode
vsim -c tb_seq_detector_var -do "run -all; quit"

# ---- GUI mode alternative ----
# vsim tb_seq_detector_var
# add wave *
# run -all
