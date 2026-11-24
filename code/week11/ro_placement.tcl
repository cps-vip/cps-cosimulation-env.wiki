# ro_placement.tcl — lock every RO into ONE slice, with the SAME LUT positions in every slice.
#
#   Each RO = 4 LUTs (u_and, u_inv1, u_inv2, u_inv3) = the 4 LUTs (A,B,C,D) of one slice.
#   Same slice type + same LUT order for every RO  ->  identical routing for every RO.
#   That's what makes the PUF measure *chip* randomness instead of *layout* differences.
#
# Use: Vivado -> Settings -> Implementation -> Place Design -> tcl.pre = this file
#      (or paste into the Tcl console after synthesis, then run implementation).
#
# Target: Zynq-7020 (PYNQ-Z1, xc7z020clg400-1). After implementation, CHECK in Device view
# that all 32 ROs sit in a neat grid, and read the "site type" lines this script prints.

set N_RO   32
set COLS   4          ;# ROs per row of the grid
set X0     40         ;# starting SLICE_X
set XSTEP  4          ;# step by an EVEN number so every RO lands in the same slice position/type
set Y0     50         ;# starting SLICE_Y
set YSTEP  2          ;# skip a row between ROs to reduce neighbour coupling

# LUT order inside the slice — identical for every RO
set BELS  {A6LUT B6LUT C6LUT D6LUT}
set CELLS {u_and u_inv1 u_inv2 u_inv3}

set first_type ""
for {set i 0} {$i < $N_RO} {incr i} {
    set x    [expr {$X0 + ($i % $COLS) * $XSTEP}]
    set y    [expr {$Y0 + ($i / $COLS) * $YSTEP}]
    set site "SLICE_X${x}Y${y}"

    # sanity check: every RO should use the same kind of slice (SLICEL vs SLICEM)
    set stype [get_property SITE_TYPE [get_sites $site]]
    if {$first_type eq ""} { set first_type $stype }
    if {$stype ne $first_type} {
        puts "WARNING: RO $i at $site is $stype but RO 0 is $first_type -- adjust X0/XSTEP"
    }

    foreach cell $CELLS bel $BELS {
        set c [get_cells -hierarchical -filter "NAME =~ *g_ro\[$i\].u_ro/$cell"]
        if {[llength $c] != 1} {
            puts "ERROR: could not find exactly one cell for RO $i / $cell (found [llength $c])"
            continue
        }
        set_property BEL $bel  $c      ;# BEL first, then LOC (Xilinx's documented order)
        set_property LOC $site $c
    }
}
puts "ro_placement.tcl: placed $N_RO ROs, slice type = $first_type"
