
read_verilog ../Design/Accumulator.v

hierarchy -check -top Accumulator

synth -top Accumulator

# Convert clock enable and synchronous reset
dffunmap

# Map flip-flops to library cells
dfflibmap -liberty ../Libraries/NangateOpenCellLibrary_typical.lib

# Map combinational logic
abc -liberty ../Libraries/NangateOpenCellLibrary_typical.lib

clean

stat -liberty ../Libraries/NangateOpenCellLibrary_typical.lib

write_verilog -noattr ../Design/ACCnet_List.v
