# Sky130 Layout Verification and Parasitic Extraction Flow

Automated Tcl flow (Magic + ngspice) on the SkyWater sky130A PDK.
Layout under test: sky130_fd_sc_hd__inv_1 (library standard cell).

## Flow
1. `flow.tcl` loads the layout in Magic and runs DRC (0 errors).
2. It extracts a netlist without parasitics (`_ref.spice`) and one with
   parasitic capacitance (`_pex.spice`, 15 capacitors vs 0).
3. `tb_ref.spice` and `tb_pex.spice` measure propagation delay in ngspice
   (1.8 V, 10 fF load, tt corner).

## Results
| | ref | pex | Increase |
|---|---|---|---|
| tphl | 46.1 ps | 47.5 ps | +2.9% |
| tplh | 93.0 ps | 96.0 ps | +3.2% |
![Magic layout of sky130_fd_sc_hd__inv_1](layout.png)
![ngspice delay results](results.png)


## Run
    magic -dnull -noconsole -T sky130A flow.tcl
    ngspice -b tb_ref.spice
    ngspice -b tb_pex.spice

## In progress
Hand-built inverter from sky130 pcell transistors (placed, not yet routed).

