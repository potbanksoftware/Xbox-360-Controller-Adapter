# Xbox-360-Controller-Adapter

PCB design files to adapt an Xbox 360 RF board to a PC controller adapter.

Also includes designs for a 3D-printable case and the necessary code.

## Repository structure

```
├── case									# OpenSCAD files for case.
├── code									# PlatformIO/Arduino code.
├── xbox_360_controller_adapter.kicad_pcb	# KiCad board layout
├── xbox_360_controller_adapter.pro			# KiCad Project
└── xbox_360_controller_adapter.sch			# KiCad Schematic
```


## Assembly

### PCB Components

| Reference	| Description								| Notes																					|
| ---------	| ----------------------------------------- | ------------------------------------------------------------------------------------- |
| J1		| USB Type C socket (XXX pins)				| TODO: Link																			|
| R1 R2		| 0805 Resistor 5.1kΩ						| USB C CC pin resistors																|
| J2		| 4 pin right angle 2.54mm "DuPont" header	| Optional. For power and data instead of USB C. Fit this or J1, R1 & R2				|
| U2		| ATtiny414-SS								| TODO: Link																			|
| U1		| AZ1117-3.3								| TODO: Link																			|
| C1 C2		| 10uF Electrolytic Capacitor				| TODO: Link (Capacitor_SMD:CP_Elec_4x5.4)												|
| J3		| 7 pin right angle 2.54mm "DuPont" header	| For wires running to RF board.														|
| D1		| 5mm x 2mm rectangular LED (red)			| TODO: Link																			|
| R3		| 0805 Resistor 1kΩ							| For power LED D1 																		|
| C3		| 100nF Ceramic Capacitor 0808				| For U2																				|
| J4		| 6 pin right angle 2.54mm "DuPont" header 	| For programming and UART.																|
| J5		| 4 pin right angle 2.54mm "DuPont" header 	| Exposes remaining GPIO pins.															|
| R4 R5		| 0805 Resistor 10kΩ						| Optional pull-ups for data and clock lines. Required if RF board doesn't have them.	|

### Case Hardware

* 3x M3x16mm Countersunk bolt, to fix PCBs to case
* 3x M3x4mm Countersunk bolt, to affix lid
* 3x M3x7mm hex standoff, between PCBs
* 3x M3x5mm hex standoff, to hold down the top PCB. The 4mm bolt screws into this.
* Square of vellum/coated paper, approx 60x60mm

### Wiring

TODO

### Case Assembly

TODO

## Credits

Based on the following existing projects:

* https://www.appliedcarbon.org/xboxrf.html#firmware
* https://github.com/blackfin/xbox360RFmodule (MIT Licenced)


