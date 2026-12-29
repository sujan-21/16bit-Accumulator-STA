
# Clock
create_clock -name clk -period 10 [get_ports clk]

# Input constraints
set_input_delay 1.0 -clock clk [get_ports {data[*] reset enable}]

set_input_transition 0.1 [get_ports {data[*] reset enable}]

# Output constraints
set_output_delay 1.0 -clock clk [get_ports {q[*] carry_out}]

set_load 0.01 [get_ports {q[*] carry_out}]
