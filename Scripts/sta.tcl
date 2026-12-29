read_liberty ../Libraries/NangateOpenCellLibrary_typical.lib

read_verilog ../Design/ACCnet_List.v

link_design Accumulator

read_sdc ../Constraints/accumulator.sdc

report_checks -path_delay max > ../Report/timing_report.txt

report_worst_slack -max > ../Report/worst_slack.txt

report_tns > ../Report/tns_report.txt
