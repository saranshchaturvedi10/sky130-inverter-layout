# flow.tcl - DRC + parasitic extraction flow for sky130A
set cell sky130_fd_sc_hd__inv_1
addpath $::env(PDK_ROOT)/sky130A/libs.ref/sky130_fd_sc_hd/mag
load $cell
select top cell

# 1. DRC
drc catchup
puts "DRC error count:"
drc count total

# 2. Extraction
extract do local
extract all

# 3. Netlist without parasitics (reference)
ext2spice lvs
ext2spice -o ${cell}_ref.spice

# 4. Netlist with parasitic capacitance (post-layout)
ext2spice default
ext2spice cthresh 0
ext2spice -o ${cell}_pex.spice

puts "Flow done"
quit -noprompt
