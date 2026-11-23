## ro_only.xdc — constraints for a BOARD-FREE build test of the PUF core (top = puf_sweep).
## No pin assignments: use this to check synthesis / implementation / bitstream on the
## PYNQ-Z1 part (xc7z020clg400-1) before a real PYNQ top level exists.
## Do NOT add puf.xdc at the same time (its pins are for a Basys 3).

## Pretend 100 MHz system clock on the clk port
create_clock -period 10.000 -name sys_clk [get_ports clk]

## The ROs are intentional combinational loops
set_property ALLOW_COMBINATORIAL_LOOPS TRUE [get_nets -hierarchical -filter {NAME =~ *g_ro*u_ro/w*}]

## Don't time paths out of the RO-clocked counters
set_false_path -from [get_cells -hierarchical -filter {NAME =~ *g_ro*u_cnt/count_reg*}]

## Test-only: pins are unassigned, so let the bitstream generate anyway.
## (These checks normally stop you from damaging a real board — remove them for a real build.)
set_property SEVERITY {Warning} [get_drc_checks NSTD-1]
set_property SEVERITY {Warning} [get_drc_checks UCIO-1]
set_property SEVERITY {Warning} [get_drc_checks LUTLP-1]
