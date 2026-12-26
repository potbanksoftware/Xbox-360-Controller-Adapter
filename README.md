# Xbox-360-Controller-Adapter

Bare PCB for converting an [RF board](https://xenonlibrary.com/wiki/RF_Board) from an Xbox 360 into a DIY adapter to use wireless controllers with PC.
Microsoft used to make an official adapter but it's long discontinued and goes for about £20 used.
RF modules can be found for about £5 and with this board and the necessary components you can make your own for about £10 in total.

This repository contains the PCB design files to adapt an Xbox 360 RF board to a PC controller adapter, alongside designs for a 3D-printable case and the necessary code.

<a href="https://lectronz.com/products/ggPakcgwupUOj5_z81QBOEfGw1ZQ4RGsTSt914QU/preview" alt="Buy it on Lectronz"><img src="https://lectronz-images.b-cdn.net/static/badges/buy-it-on-lectronz-small.png" /></a>

## Repository structure

```
├── case                                    # OpenSCAD files for case.
├── code                                    # PlatformIO/Arduino code.
├── xbox_360_controller_adapter.kicad_pcb   # KiCad board layout
├── xbox_360_controller_adapter.pro         # KiCad Project
└── xbox_360_controller_adapter.sch         # KiCad Schematic
```


## Assembly

### PCB Components

| Reference	| Description								| Notes																					|
| ---------	| ----------------------------------------- | ------------------------------------------------------------------------------------- |
| J1		| USB Type C socket (16 pins)				| https://www.aliexpress.com/item/1005007419369264.html (Q 16Pin version)				|
| R1 R2		| 0805 Resistor 5.1kΩ						| USB C CC pin resistors																|
| J2		| 4 pin right angle 2.54mm "DuPont" header	| Optional. For power and data instead of USB C. Fit this or J1, R1 & R2				|
| U2		| ATtiny414									| https://www.mouser.co.uk/en/ProductDetail/Microchip-TechnologyATTINY414-SSNR			|
| U1		| AZ1117-3.3 SOT-89-3						| https://www.mouser.co.uk/en/ProductDetail/Diodes-Incorporated/AZ1117CR-3.3TRG1		|
| C1 C2		| 10uF Electrolytic Capacitor, 4mm diameter | https://www.mouser.co.uk/en/ProductDetail/Wurth-Elektronik/865080440002				|
| J3		| 7 pin right angle 2.54mm "DuPont" header	| For wires running to RF board.														|
| D1		| 5mm x 2mm rectangular LED (red)			| https://www.aliexpress.com/item/1005007537249043.html									|
| R3		| 0805 Resistor 1kΩ							| For power LED D1 																		|
| C3		| 100nF Ceramic Capacitor 0808				| For U2																				|
| J4		| 6 pin right angle 2.54mm "DuPont" header 	| For programming and UART.																|
| J5		| 4 pin right angle 2.54mm "DuPont" header 	| Optional. Exposes remaining GPIO pins.												|
| R4 R5		| 0805 Resistor 10kΩ						| Optional pull-ups for data and clock lines. Required if RF board doesn't have them.	|

[View interactive bill of materials](https://potbanksoftware.github.io/Xbox-360-Controller-Adapter/ibom.html).

### Case Hardware

* 3x M3x16mm Countersunk bolt, to fix PCBs to case
* 3x M3x4mm Countersunk bolt, to affix lid
* 3x M3x7mm hex standoff, between PCBs
* 3x M3x5mm hex standoff, to hold down the top PCB. The 4mm bolt screws into this.
* Square of vellum/coated paper, approx 60x60mm

### Wiring

You can either use DuPont-style jumper wires ([like this](https://www.aliexpress.com/item/1005013188366151.html)) cut in half, or crimp female connectors on yourself.
You'll probably want an 8 pin housing too ([such as these](https://www.aliexpress.com/item/1005009281431363.html)).

All but one wire can be soldered to test points on the RF board.
I recommend double checking the test points on your RF board match those shown below (and on the PCB) by testing continuity with the pins on the main connector in the corner of the RF board (pinout shown below).
The final wire, for the button in the middle of the LED ring, must be soldered to the back of the main connector (or desolder the connector and use the through-hole pad).
Try to keep the wires short to minimise interference, and make sure the bolt holes aren't obstructed.

![Diagram of RF board main connector](https://github.com/potbanksoftware/Xbox-360-Controller-Adapter/blob/master/images/connector.png)

![Photograph of wiring between PCB and RF board](https://github.com/potbanksoftware/Xbox-360-Controller-Adapter/blob/master/images/wiring_assembly.JPG)


| Pin | Function | Connect To     |
| --- | -------- | -------------- |
| 1	  | 3.3V     | TP18           |
| 2	  | D–       | TP14           |
| 3	  | D+       | TP13           |
| 4	  | Switch   | Main connector |
| 5	  | Data     | TP16           |
| 6	  | Clock    | TP15           |
| 7	  | Ground   | TP19           |



### Case Assembly

Your RF module might have a small white plastic cover over the LEDs and button, which must be removed before assembling. It just unclips.

Cut an approximately 55mmx45mm square of vellum, coated paper or plain printer paper.
Punch four holes to match the positions of the pegs on the case lid.
A holepunch or leather punch will work.

Place the vellum over the pegs and trace around the button arm and the bolt hole, and cut out to make space.
Then place back over pegs and use a soldering iron (a heat-set insert tip works great) to melt the plastic down to hold the vellum in place.

![Photograph of vellum installed in case lid](https://github.com/potbanksoftware/Xbox-360-Controller-Adapter/blob/master/images/vellum.JPG)

Insert the PCB into the case with the components facing up.
Secure the PCB in place with the 16mm bolts and 7mm hex standoffs.

![Photograph of the PCB inserted into the case with bolts and standoffs installed](https://github.com/potbanksoftware/Xbox-360-Controller-Adapter/blob/master/images/case_with_pcb.JPG)

Connect the wires from the RP board, being mindful of correct orientation.

![Photograph of wiring between PCB and RF board](https://github.com/potbanksoftware/Xbox-360-Controller-Adapter/blob/master/images/wiring_assembly.JPG)

Then place the RF board into the case and onto the bolts. It can be a little stiff.
Secure the RF board with the 5mm hex standoffs.

![Photograph of the RF board inserted into the case with standoffs installed](https://github.com/potbanksoftware/Xbox-360-Controller-Adapter/blob/master/images/case_with_rf.JPG)

Place the lid on the case and secure with the 5mm bolts.

![Photograph of the closed case with bolts installed](https://github.com/potbanksoftware/Xbox-360-Controller-Adapter/blob/master/images/case_closed.JPG)



## Credits

Based on the following existing projects:

* https://www.appliedcarbon.org/xboxrf.html#firmware
* https://github.com/blackfin/xbox360RFmodule (MIT Licenced)
