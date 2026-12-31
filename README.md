# SF2000
Spitfire 2000, A low-end 42 MHz Amiga Accelerator based on the Motorola 68SEC000 CPU
 
***
 
This is WORK IN PROGRESS, a DIY hobby project. If you are going to make and sell boards you are also the one doing the customer support.
 
**Revision 3A is brand new and has not been tested yet.**
 
IMPORTANT **Please do not build Revision 2B.** We have found problems with the bus isolation on that revision which cause SRAM corruption. The Rev. 2B and Rev. 1B bills of material further down are kept for reference only.
 
***
 
The firmware for this board is in a separate repository available here: <br />
https://github.com/jbilander/SF2000-FW
<br />
 
***
 
Revision 3A
<br />
<a href="images/SF2000_rev3a_3Dview_topside.png">
<img src="images/SF2000_rev3a_3Dview_topside.png" width="360" height="247">
</a>
<a href="images/SF2000_rev3a_3Dview_underside.png">
<img src="images/SF2000_rev3a_3Dview_underside.png" width="360" height="247">
</a>
<br />
Full schematic: <a href="images/SF2000_rev3a_schematic.pdf">SF2000_rev3a_schematic.pdf</a>
 
***
 
Revision 1B
<br />
<a href="images/SF2000_pic1.png">
<img src="images/SF2000_pic1.png" width="360" height="264">
</a>
<a href="images/SF2000_pic2.png">
<img src="images/SF2000_pic2.png" width="360" height="264">
</a>
 
***
 
<a href="images/SF2000_pic3.jpg">
<img src="images/SF2000_pic3.jpg" width="360" height="270">
</a>
<a href="images/SF2000_pic4.jpg">
<img src="images/SF2000_pic4.jpg" width="360" height="270">
</a>

***
 
BOM Rev. 3A
---------
Rev. 3A replaces the four asynchronous SRAMs with a single SDRAM, swaps the Efinix Trion for an Intel/Altera MAX 10,
drops the on-board IDE interface, and adds an ESP32-C5 module and an RP2354A. Values and packages below are taken
straight from the KiCad netlist.
 
Designator  | Name/Value   | Package | Notes
-|-|-|-|
U1 | Voltage Regulator 3.3V, <br /> LM1117-3.3 or <br /> AMS1117-3.3 | SOT-223 | 3.3V 1A Low Drop-Out (LDO) Linear Voltage Regulator, main `3V3` rail <br />[LM111733QDCYRQ1](https://www.mouser.com/en/ProductDetail/595-LM111733QDCYRQ1) is the automotive-qualified LM1117-3.3 in SOT-223-4; any ordinary LM1117-3.3 in SOT-223 does the same job, and AMS1117-3.3 from AliExpress is a cheap alternative
U2 | Voltage Regulator 4.3V, ABLIC S-1132B43-M5T1U or TPS73643DBVR | SOT-23-5 | 4.3V LDO, the `4V3` supply rail for the CBT FET bus switches U4,U5,U6 <br />[S-1132B43-M5T1U](https://www.mouser.com/en/ProductDetail/628-S-1132B43-M5T1G)
U3 | Voltage Regulator 3.3V, TLV75533PDYDR | SOT-23-5 with thermal pad (DYD), 2.9 x 2.8mm | 3.3V 500mA LDO, separate `3V3_C5` rail for the ESP32-C5 module so its Wi-Fi bursts stay off the FPGA rail. The DYD package has the same outline as the DBV but adds a centre thermal pad: TI rates it at 60.3 °C/W R-theta-JA on their EVM against 100.8 °C/W for the DBV, or 92.5 vs 231.1 °C/W on a bare JEDEC board, so what you actually get depends on how much copper the pad is given. **The pad is internally connected to GND and is what carries the heat away, so it has to be soldered down properly when you build the board.** The layout already gives it a solid connection to the ground pour with stitching vias straight down to the GND plane, but that path only works if the pad itself is wetted - so use stencilled solder paste and a reflow oven or hotplate rather than hand-soldering just the five leads. A dry centre pad puts you back at a plain SOT-23-5 <br />[TLV75533PDYDR](https://www.mouser.com/en/ProductDetail/595-TLV75533PDYDR)
U4,U5 | Digital Bus Switch 24-Bit FET, SN74CBT16211CDGGR or SN74CBT16811CDGGR | TSSOP-56 | FET level-shifter, Amiga +5V bus <-> 3V3 <br />[SN74CBT16211CDGGR](https://www.mouser.com/en/ProductDetail/595-SN74CBT16211CDGG) (Mouser's own part number drops the trailing R, but it is the cut-tape CDGGR)
U6 | Digital Bus Switch 8-Bit FET, SN74CBT3244CPWR | TSSOP-20 | FET level-shifter for the remaining control lines. Bank 1 (`1OE` = `OE_ABUS`) carries `R/W`, `/LDS`, `/UDS` and `/AS`; bank 2 (`2OE` tied to GND, so always on) carries `/BR`, `/BGACK`, `/BG` and `/DTACK` - all eight channels are in use. Note the **C**: the plain `SN74CBT3244` is obsolete and TI names the `C` as its drop-in replacement, which also adds -2V undershoot protection on the A and B ports - worth having on a 5V Amiga bus <br />[SN74CBT3244CPWR](https://www.mouser.com/en/ProductDetail/595-SN74CBT3244CPWR)
U7 | Bus Transceiver 16-Bit with 30 Ω series termination, 74LVC162245ADGG | TSSOP-48 (SOT362-1) | Buffers the D0-D15 data bus, direction and output-enable driven by the FPGA (`DATA_DIR`, `OE_D_HIGH`, `OE_D_LOW`). The `162245` is the 16245 with 30 Ω series resistors built into the outputs, damping the edges into the data-bus traces without 16 discrete resistors. Same 48-pin Widebus pinout as the SN74LVC16245A it replaces (1DIR=1, 2DIR=24, 2OE=25, 1OE=48, VCC 7/18/31/42, GND 4/10/15/21/28/34/39/45), inputs tolerant to 5.5V, and IOFF so it will not load the Amiga bus when the card's 3V3 is down. Orientation matters when reading the firmware: the **A side faces the Amiga bus** and the B side is the local 3V3 bus shared by U10 and the FPGA, so `DATA_DIR` high is A -> B, a read. RN7 pulls it up, so the resting direction is inward and the card does not drive the Amiga's data bus by default - the same principle as R29 on U14, but the opposite polarity because there the A side faces the FPGA instead. Note that resting in read still leaves U7 driving the local 3V3 bus, and that on fast-RAM cycles U7 is disabled altogether because the FPGA sources D0-D15_3V3 from the SDRAM itself. Safest sequencing is to change `DATA_DIR` only while both `/OE` are high, and to disable U7 before the FPGA starts driving the local bus <br />[74LVC162245ADGG](https://www.mouser.com/en/ProductDetail/771-74LVC162245ADGG) / [datasheet](https://assets.nexperia.com/documents/data-sheet/74LVC_LVCH162245A.pdf)
U8 | Intel/Altera MAX 10 FPGA, 10M04SCU324**I7G** | BGA-324, 15x15mm, 0.8mm pitch | 4000 LE, internal configuration flash and UFM. It has to be the `S` **single-supply** variant - there is no 1.2V core rail on this board. **The speed grade changed late and it matters.** Rev. 3A was developed on a `C8G`, the slowest grade offered, and that part closes timing fine until DMA into fast RAM is added. With DMA it does not: a 48-seed placement sweep gave a best of **-0.049 ns** with the distribution centred near -0.53 and not one seed passing, which is the part being out of road rather than the placer being unlucky. The `I7G` is one grade faster (MAX 10 commercial is -C7/-C8, industrial -I6/-I7), same U324 package, same single-supply variant, and closes at **+0.362 ns** with 8 of 16 seeds passing and zero violated paths - and it does that at the industrial **100 °C** corner where the C8G was being judged at 85 °C, so it absorbs 15 °C more derating and still clears by 0.41 ns more. **Downsizing to a 10M02 is now effectively closed:** the Fitter still reports `10M02SCU324I7G` as compatible and the design uses only about 1060 of 4000 logic cells, but `sfsd.device` is 12,432 bytes and the 10M02's user flash is 12 KB - 144 bytes short - where the 10M04's UFM0 is 16 KB. If the SD card driver is to live in the FPGA's own flash and be presented during autoconfig, the 10M04 is required. The KiCad symbol and footprint are still drawn as a 10M02, which stays pin-compatible, so the board itself does not change. In Quartus set both `VCCA voltage` and `VCC_ONE voltage` to **3.3V** under Operating Settings and Conditions - the single-supply MAX 10 is specified at either 3.0V or 3.3V nominal and this board is on the upper one, so the 3.0V default would have the Timing Analyzer modelling a device you do not have. **With the I7G you must also set the junction temperature range to -40 and 100 °C** in the same dialog - leaving it at the commercial 0/85 analyses a corner the part is not binned for, and Quartus will not warn you. **Known deviation:** the datasheet asks for VCCA to reach VCC_ONE through a filter, and here all four VCCA groups sit directly on the `3V3` net with only local decoupling. VCCA is the PLL's analog supply and the PLL generates the SDRAM clock, so if the 171.818 MHz ever looks jittery this is the first thing to suspect rather than the SDRAM controller <br />[10M04SCU324I7G](https://www.digikey.co.uk/en/products/detail/altera/10M04SCU324I7G/18175944) (DigiKey 544-10M04SCU324I7G-ND). Buy from stock rather than on lead time - manufacturer standard lead time shows as 12 to 33 weeks depending on region. Mouser did not list the I7G variant when this was checked, only the C8G, so check availability before relying on either distributor
U9 | W25Q16JVSNIQ 16 Mbit SPI NOR Flash memory | SOIC-8_3.9x4.9mm_P1.27mm (150-mil Narrow JEDEC SOIC) | [W25Q16JVSNIQ](https://www.digikey.com/en/products/detail/winbond-electronics/w25q16jvsniq/6193768) or [AT25SF161B-SSHD-T](https://www.mouser.com/en/ProductDetail/724-AT25SF161BSSHDT)
U10 | Motorola CPU MC68SEC000AA20 20MHz | QFP-64_14x14mm_Pitch0.8mm | [MC68SEC000AA20](https://shop.tvsat.com.pl/en_GB/searchquery/68sec000/1/phot/5?url=68sec000)
U11 | SDRAM 8Mx16 (128 Mbit), <br /> IS42S16800J-5BL **(-5, preferred)** or <br /> AS4C8M16SA-6BINTR or <br /> IM1216SDBABG-6I | TFBGA-54, 8x8mm, 0.8mm pitch | Replaces the four SRAMs of Rev. 2B. 128 Mbit is 16 MB, which is the whole address space the MC68SEC000 can reach, so there is nothing to gain from a bigger part. **Fit a -5 speed grade if you can.** The controller clocks the SDRAM at 171.818 MHz (5.8201 ns) with CAS latency 3 - see the SDRAM section below - and a -5 part is specified to tCK3 = 5 ns, so it has 16% margin. A **-6 part is rated 166 MHz at CL3, tCK3 = 6 ns, so 171.818 MHz is 3.0% over specification** with no CL4 to fall back on. Everything else about a -6 is fine at this clock: tAC3 of 5.0 ns costs 200 ps of a 6.02 ns read margin, tIS/tIH are identical to the -5 so write margin is untouched, and the longer tRCD/tRP/tRAS/tRC are already covered by the controller's existing cycle counts with no RTL change and no extra wait states (verified against the checker model across 16 configurations - both clock grids, both line standards, both densities, both grades - 0 violations, same 1.709 average). So a -6 will very likely run, since speed grades are binned and a -6 is often a -5 die - but **it is an overclock and it is untested as of rev 3A**. It will be tested, and this note updated. SDRAM run past tCK fails as occasional wrong bits rather than cleanly, which is unpleasant to diagnose remotely, so the -5 is the recommendation for a board other people will build. Ball `G1` is the 256 Mbit part's `A12` and a **no-connect on the 128 Mbit parts**; it is tied to GND on rev 3A, so a mis-populated 256 Mbit part degrades to 128 Mbit behaviour instead of running with a floating row address input. That also means the footprint is now **128 Mbit only** - `A12` is no longer routed to the FPGA, because a 24-bit address bus cannot reach a 256 Mbit part anyway. On the Alliance part the `-6BINTR` suffix is cut tape and `-6BIN` is the tray version of the same device, which costs noticeably more <br />[AS4C8M16SA-6BINTR](https://www.mouser.com/en/ProductDetail/913-4C8M16SA-6BINTR) / [IM1216SDBABG-6I](https://www.mouser.com/en/ProductDetail/822-IM1216SDBABG-6I)
U12 | 74HCT2G14GV,125 Dual Schmitt Trigger Inverter | TSOP-6 / SOT457 / SC-74 | Drives the SD_LED header J9 and the /SD_ACTIVE pin J10 at +5V <br />[74HCT2G14GV,125](https://www.mouser.com/en/ProductDetail/771-HCT2G14GV125)
U13 | ESP32-C5-WROOM-1U-N8R8 | Module, 18 x 25.5mm, U.FL antenna connector | The `-1U` variant uses an external antenna, so no PCB antenna keep-out is needed under or beside the module. If you fit the PCB-antenna `-1` variant instead, the module has to be moved so its antenna end hangs over the board edge <br />[ESP32-C5-WROOM-1U-N8R8](https://www.mouser.com/en/ProductDetail/356-ESP32C5WRM1UN8R8) / [ESP32-C5-WROOM-1-N8R8](https://www.mouser.com/en/ProductDetail/356-ESP32C5WROM1N8R8)
U14 | Level shifter 74LVC8T245PW,118 | TSSOP-24 | Clockport data bus CP_D0-CP_D7. 3V3 on the A side, +5V on the B side, direction from the FPGA on `CP_D_DIR` and output-enable on the shared `CP_BUF_OE` <br />[74LVC8T245PW,118](https://www.mouser.com/en/ProductDetail/771-74LVC8T245PW118)
U15 | Level shifter 74LVC8T245PW,118 | TSSOP-24 | Clockport address and control: CP_A2-CP_A5, `/CS`, `/IORD`, `/IOWR` and `/RTC_CS`. Wired the same way round as U14 - 3V3 on the A side, +5V on the B side - with DIR tied to 3V3 so it always drives A -> B, i.e. 3V3 -> +5V. `/OE` is the shared `CP_BUF_OE`, so this transceiver is held in high-impedance along with U14 until the FPGA is configured. All eight channels are used, so there is no spare width left here <br />[74LVC8T245PW,118](https://www.mouser.com/en/ProductDetail/771-74LVC8T245PW118)
U16 | Raspberry Pi RP2354A | QFN-60, 7x7mm, 0.4mm pitch | MCU with 2 MB stacked flash. SPI slave to the FPGA (`SS_RP2354`, `IRQ_RP2354`) plus a UART link to the ESP32-C5 <br />[RP2354A (SC1511-A4)](https://www.mouser.com/en/ProductDetail/358-SC151113)
U17 | 74LVC1G57GV Configurable Multiple-Function Gate | TSOP-6 / SOT457 / SC-88A | Wired as XNOR with A and B tied together: CLK7M = CCK XNOR CCKQ (replaces the SN74LVC2G86DCUR XOR of Rev. 2B). This is how the 7 MHz is generated on every supported machine - the real 7M is not present on the co-pro slot of the early German A2000, nor on A500 Rev 3 and Rev 5, but CCK and CCKQ always are <br />[74LVC1G57GV,125](https://www.mouser.com/en/ProductDetail/771-LVC1G57GV125)
U18 | 74LVC1G07SE-7 Single Buffer with Open-Drain Output | SOT-353 / SC-70-5 / TSSOP-5 | Drives the clockport `/RESET` on J12 pin 40. The FPGA asserts `CP_RESET` on ball D10, U18 passes it through as an open-drain output `CP_RST`, and RN6 pulls that up to **+5V** - so the buffer does the 3V3 -> 5V translation as well. This replaces the earlier arrangement where the clockport reset came straight off the goldfinger, and it lets the FPGA reset a wedged clockport device on its own without rebooting the machine, which is what the FPGA-owned mode needs. Decoupled by C19 <br />[74LVC1G07SE-7](https://www.mouser.com/en/ProductDetail/621-74LVC1G07SE-7)
J1 | Goldfingers on PCB, 86-pin | ENIG | Order PCB with Goldfingers, ENIG and 45 degrees chamfered edge (or chamfer the edge yourself with a file). The soldermask is also opened between the finger pads - not electrically necessary, but it makes the chamfer obvious to JLCPCB, who otherwise tend to skip it even when it is selected
J2 | CFGIN-header, Two-Pin Header | 2.54mm (1 x 2) | Put a jumper shunt here to activate autoconfig, or a CONFIGOUT-wire from another device into pin 2. Pin 2 is pulled up to +5V by R21
J3 | JTAG-header | Dual row 2.54mm (2 x 5) Pin Male Header |
J4 | JP-header JP2, JP3 | 2.54mm (2 x 2) Pin Male Header | JP2 = Generate E-CLK (if the internal 68k is removed from the socket), JP3 = MapROM
J5 | SWD pads, SWCLK / GND / SWDIO | 2.54mm (1 x 3) | Serial Wire Debug for U16 (RP2354A)
J6 | ESP32 UART0, TX0 / RX0 | 2.54mm (1 x 2) Pin Male Header | Console and flashing header for U13
J7 | VCC/GND Two-Pin Header | 2.54mm (2 x 1) | VIN +5V <br /> used when programming the FPGA standalone (card not installed in the Amiga). Be careful with orientation, check polarity BEFORE plugging-in a phone charger or similar here
J8 | GCT MEM2055-00-190-01-A Micro SD Card Socket | 9-pin push-pull micro-SD socket | Wired for 4-bit SDIO as well as 1-bit SPI: SD_CS=DAT3, SD_MOSI=CMD, SD_MISO=DAT0, SD_D1=DAT1, SD_D2=DAT2
J9 | SD_LED header, Two-Pin Header | 2.54mm (2 x 1) | Driven by U12 inverter buffer when /SD_CS is being asserted. Connect here to drive an external HDD-LED
J10 | SD_ACTIVE low signal, Right angle Single-Pin Header | 0.64 mm square pin angled | Driven by U12 inverter buffer when /SD_CS is being asserted. Connect from here to a [LED-board](https://github.com/jbilander/A500_IDE_LED_board) (Active low +5V-signal)
J11 | RP2354A UART0, TX0 / RX0 | 2.54mm (1 x 2) Pin Male Header | Console header for U16
J12 | CLOCKPORT-header | 2.00mm 22-Pin (2x11) Pin Male Header | Caution: This header is +5V levels. Be careful with orientation. `/RESET` on pin 40 is driven by the FPGA through U18 rather than coming from the Amiga bus, so a wedged device can be reset on its own. Every signal on the header now has a path to the FPGA except `/RTC_DS` on pin 24, which only has its pull-up
J13 | JP-header JP1 | 2.54mm (2 x 1) Pin Male Header | 7 MHz / Turbo selector
J14 | USB-C Receptacle USB 2.0, HRO TYPE-C-31-M-12 | 16-pin SMD | Native USB for the ESP32-C5 (U13)
J15 | SPI-header: CS0, PROG_DET, SCK, MISO, MOSI, GND | 2.54mm (1 x 6) Pin Male Header | External SPI access to U9. `PROG_DET` tells the FPGA that a programmer is attached so it releases the bus
J16 | USB-C Receptacle USB 2.0, HRO TYPE-C-31-M-12 | 16-pin SMD | Native USB for the RP2354A (U16), UF2 / BOOTSEL
S1 | 4-way DIP switch, TDB04H0SB1R | SMD, 1.27mm pitch | Autoconfig fast-RAM size, RAMSZ0-RAMSZ3. Pulled up by RN1, so **all switches OFF, or the switch not fitted at all, means 8 MB**
X1 | Crystal Oscillator 20 MHz | Oscillator 5.0 x 3.2mm, 4-pad | **Do not populate.** Every internal clock is derived from the 7 MHz reconstructed by U17, through the FPGA PLL. X1 is kept in the design in case a free-running clock is needed later; it lands on a dedicated clock input (CLK0p) through R3. Leave the pads empty until then
Y1 | Crystal 12 MHz, ABM8-272-T3 | 3.2 x 2.5mm, 4-pad | CL = 10 pF, +/-30 ppm. With C49/C50 = 15 pF and R12 = 1k this is the RP2350/RP2354 reference oscillator circuit <br />[ABM8-272-T3](https://www.digikey.com/en/products/detail/abracon-llc/ABM8-272-T3/22472366)
L1 | Inductor 3.3uH, AOTA AB201610S3R3101T | 2.0 x 1.6mm SMD shielded power inductor | Switching inductor for the RP2354A internal core buck regulator (`VREG_LX`)
BT1,BT2 | Tactile push button | 3 x 4 x 2mm SMD, 2-pin | BT1 = BOOT (pulls `BOOTSEL` low through R13), BT2 = RESET (pulls `RUN` low) for U16
BT3,BT4 | Tactile push button | 3 x 4 x 2mm SMD, 2-pin | BT3 = BOOT (IO28 strap), BT4 = EN/RESET for U13
R1 | 22 Ω Resistor | 0603 | Series damping on `CLK_SDRAM`, straight off the FPGA PLL output pin
R2 | 33 Ω Resistor | 0603 | Series damping on the 7 MHz generated by U17, into the FPGA clock input
R3 | 33 Ω Resistor | 0603 | Series damping on `OSC_CLK` from X1 (only relevant if X1 is fitted)
R4 | 33 Ω Resistor | 0603 | Series damping on `CLKCPU` from the FPGA to U10
R5 | 33 Ω Resistor | 0603 | Series damping on SPI MOSI
R6 | 33 Ω Resistor | 0603 | Series damping on SPI SCLK
R7 | 33 Ω Resistor | 0603 | Series damping on `SD_CLK` to the micro SD card
R8 | 33 Ω Resistor | 0603 | RC filter into the RP2354A `VREG_AVDD` analog supply, together with C9
R9,R10 | 27 Ω Resistor | 0603 | USB series resistors for D+ / D- on J16
R11 | 330 Ω Resistor | 0603 | Series resistor for the SD_LED header J9, adjust to your LED and preferred brightness
R12 | 1k Ω Resistor | 0603 | Series resistor on `XOUT` of Y1 (RP2354A reference circuit)
R13 | 1k Ω Resistor | 0603 | Series resistor between `BOOTSEL` and the BOOT button BT1
R14 | 4.7k Ω Resistor | 0603 | Pull-up for `RUN` on U16, with C44 as the reset delay
R15,R16 | 5.1k Ω Resistor | 0603 | USB-C CC1 / CC2 pull-downs for J16
R17,R18 | 5.1k Ω Resistor | 0603 | USB-C CC1 / CC2 pull-downs for J14
R19 | 10k Ω Resistor | 0603 | Pull-up for JTAG `TDI` to 3V3
R20 | 10k Ω Resistor | 0603 | Pull-down for JTAG `TCK`
R21 | 10k Ω Resistor | 0603 | Pull-up for /CFGIN to +5V (J2 pin 2)
R22 | 10k Ω Resistor | 0603 | Pull-up for `ESP32_RTS`
R23 | 10k Ω Resistor | 0603 | Pull-down for `PROG_DET`
R24 | 10k Ω Resistor | 0603 | Pull-up for the ESP32-C5 `EN` pin, forms an RC reset delay with C46
R25 | 10k Ω Resistor | 0603 | Pull-up to 3V3 for `CP_BUF_OE`, the common output-enable of U14 and U15. This is what keeps both clockport transceivers in high-impedance while the FPGA is still unconfigured, so it is the one resistor the whole power-up behaviour of the clockport hangs on
R26,R27 | 10k Ω Resistor | 0603 | Pull-ups for JP2 and JP3
R28 | 1k Ω Resistor | 0603 | Pull-down on `CP_RESET` between the FPGA and U18. It holds U18's input low while the FPGA is still unconfigured, so the open-drain output pulls the clockport `/RESET` low and the device is held in reset from power-on until the firmware releases it
R29 | 10k Ω Resistor | 0603 | Pull-down on `CP_D_DIR`, the direction input of U14. With `CP_BUF_OE` held high the direction is a don't-care, so this is partly hygiene - the 74LVC8T245 datasheet asks for unused control inputs to be held at VCC(A) or GND rather than left floating. It also picks the better resting state: DIR low means B -> A, so the default is the clockport driving the FPGA, and the FPGA is not sitting on the header's data bus between accesses. That matters because `/OE` often stays low across several cycles, leaving DIR as the only thing deciding direction
R30 | 47k Ω Resistor | 0603 | Pull-down on `/BOSS`, on the **+5V side** (J1 pin 20 and the A side of U4), not the 3V3 side. This is what tells the firmware which machine it is in: a B2000 has a 4k7 pull-up on `/BOSS` and that beats the 47k, while pin 20 is N.C. on every A500 and A500+ so the pull-down wins there. The firmware samples it once after the settle delay and takes the BOSS path or the hold-/BR-forever path accordingly. It has to be external and it has to be on the 5V side: **the MAX 10 has no programmable weak pull-down** (only pull-up or bus-hold, and bus-hold holds the last driven state, which a never-driven N.C. pin does not have), and a resistor on the 3V3 side would be looking at a floating FPGA pin whenever the CBT is disabled. The Efinix Trion of Rev. 2B did have internal pull-downs, which is why this resistor is new. Get it wrong and an A500 reads as a B2000, the firmware asserts BOSS and releases /BR, and the socketed 68000 comes back onto the bus
RN1 | Resistor pack 10k Ω (CAY16-103J4LF) | 1206 | Pull-ups for RAMSZ0-RAMSZ3 (S1) <br />[CAY16-103J4LF](https://www.digikey.com/en/products/detail/bourns-inc/cay16-103j4lf/431579)
RN2 | Resistor pack 10k Ω (CAY16-103J4LF) | 1206 | Pull-ups for JP1, `TMS`, `CONF_DONE` and `nSTATUS`
RN3 | Resistor pack 10k Ω (CAY16-103J4LF) | 1206 | Pull-ups for `ESP32_CTS`, `nCONFIG`, `SD_D2` and `SD_CS`
RN4 | Resistor pack 10k Ω (CAY16-103J4LF) | 1206 | Pull-ups for `SD_CD`, `SD_D1`, `SD_MISO` and `SD_MOSI`
RN5 | Resistor pack 10k Ω (CAY16-103J4LF) | 1206 | Mixed-rail pack: three pull-ups to **+5V** on the clockport side of U15 for `CP_CS`, `CP_IORD` and `CP_IOWR`, plus one to **3V3** for `SS_W25Q16`. The clockport strobes used to be pulled up on the 3V3 side, which did nothing while U15 was disabled - on the +5V side they hold the strobes inactive at the connector whatever the transceiver is doing. The four elements of a CAY16 are isolated, so straddling two rails in one package is fine
RN6 | Resistor pack 10k Ω (CAY16-103J4LF) | 1206 | Pull-ups to **+5V** for the clockport: `CP_RST` (the open-drain output of U18), `CP_RTC_CS`, `CP_RTC_DS` and `CP_INT6`
RN7 | Resistor pack 10k Ω (CAY16-103J4LF) | 1206 | Pull-ups to 3V3 on the bus-buffer control lines: `OE_D_HIGH`, `OE_D_LOW` and `DATA_DIR` for U7, and `OE_ABUS` for U4, U5 and U6. Quartus's "set I/O to weak pull-up prior to usermode" does not cover the whole configuration window, so these are external - they keep the data transceiver and the FET bus switches disabled until the FPGA is actually driving them
C1 | Polarized Electrolytic Capacitor 100uF | CP_Elec_6.3x7.7 mm | [Wurth SMD WCAP-AS5H 100uF](https://www.digikey.com/en/products/detail/w%C3%BCrth-elektronik/865230245004/5727885)
C2 | Polarized Electrolytic Capacitor 22uF | CP_Elec_5x5.8 mm | [Wurth SMD WCAP-AS5H 22uF](https://www.digikey.com/en/products/detail/w%C3%BCrth-elektronik/865230342002/5727846)
C3-C8 | Ceramic Capacitor 10uF | 1206 | Bulk on the 3V3, 4V3, 3V3_C5 and clockport +5V rails
C9-C11 | Ceramic Capacitor 4.7uF | 1206 | RP2354A supplies and core buck output
C12 | Ceramic Capacitor 0.47uF = 470nF | 1206 |
C13 | Ceramic Capacitor 0.22uF = 220nF | 1206 | Local reservoir at the ESP32-C5 3V3 pin
C14-C18, C73 | Ceramic Capacitor 0.1uF = 100nF | 0805 | C73 sits with C13 at the ESP32-C5 3V3 pin
C19-C46 | Ceramic Capacitor 0.1uF = 100nF | 0603 | Decoupling. C19 is the local decoupling for U18
C47,C48 | Ceramic Capacitor 0.01uF = 10nF | 0603 |
C49,C50 | Ceramic Capacitor 15pF | 0603 | Load capacitors for Y1
C51-C72 | Ceramic Capacitor 0.1uF = 100nF | 0402 | The cluster on the underside directly beneath U8 and U11
 
***
 
### Rev. 3A board layout
 
Four layer stackup. The top and bottom layers carry the signal routing with a GND pour filling the gaps,
the second layer is a solid GND plane and the third layer is a 3.3V plane.
<br />
Top layer, and the GND plane on inner layer 1:
<br />
<a href="images/SF2000_top_layer.png">
<img src="images/SF2000_top_layer.png" width="360" height="264">
</a>
<a href="images/SF2000_GND_second_layer.png">
<img src="images/SF2000_GND_second_layer.png" width="360" height="264">
</a>
<br />
The 3.3V plane on inner layer 2, and the bottom layer:
<br />
<a href="images/SF2000_3V3_third_layer.png">
<img src="images/SF2000_3V3_third_layer.png" width="360" height="264">
</a>
<a href="images/SF2000_bottom_layer.png">
<img src="images/SF2000_bottom_layer.png" width="360" height="264">
</a>
 
***
 
### Rev. 3A SDRAM: 24x the colour clock
 
The single SDRAM replaces the four asynchronous SRAMs of Rev. 2B, and it runs at
**24 x the Amiga colour clock**:
 
| | NTSC | PAL |
|-|-|-|
| 7M colour clock (U17, CCK XNOR CCKQ) | 7.159091 MHz | 7.09379 MHz |
| CPU, 6x | 42.955 MHz | 42.563 MHz |
| **SDRAM, 24x** | **171.818 MHz** | **170.251 MHz** |
 
Everything comes off one PLL fed by the 7 MHz that U17 reconstructs, and the
multipliers are integers, so **one bitstream serves both video standards** -
only the input frequency differs. The design is constrained at NTSC because it
is the tighter of the two.
 
At 24x with CAS latency 3 the memory keeps up with the 68000 almost all of the
time:
 
| access | wait states |
|-|-|
| write, row hit | 1 |
| read, row hit | 2 |
| read, row miss | 3 |
| write, row miss | 4 |
| worst case, refresh collision | 5 |
| **average over 406 accesses** | **1.709** |

These are measured by `tb_dtack`, which counts the wait states a real 68000
inserts rather than estimating them. **An earlier version of this table was one
better on every row** - 0 for a write, 1 for a row-hit read, 0.712 average - and
that was real, but it belonged to a read schedule that has since been withdrawn.
It took the DTACK *timing* from the controller's early acknowledge and the data
straight off the SDRAM's DQ pads, with no capture register. That works at 85 MHz
and cannot work at 171.818 MHz: it puts a second destination on DQ on a clock
with no capture phase, and it measured -5.085 ns. Taking both timing and data
from the registered path costs exactly one wait state per access, because the
68000 only samples DTACK at the end of S4 and at each wait-cycle boundary, so
losing 5.820 ns usually loses a whole CPU clock.
 
Three things had to be solved to get there, and all three are worth knowing if
you are reworking this board or porting the firmware.
 
**1. 3.3-V LVTTL cannot drive this clock, 3.0-V LVTTL can - on the same rail.**
With `CLK_SDRAM` assigned 3.3-V LVTTL the minimum-pulse-width slack was
-2.180 ns, i.e. the output buffer could not produce a clean 2.91 ns half period
at any drive strength. Changing only the I/O standard to 3.0-V LVTTL, with
VCCIO still physically at 3.3 V, gave +1.376 ns. It is the I/O standard that
picks the buffer, not the drive current: 12 mA and 16 mA produce byte-identical
slack, and 12 mA is marginally the better choice because the slower edge costs
read margin that is plentiful and buys write margin that is not.
 
**2. Two of the sixteen DQ balls are also bank VREF pins, and they are slow.**
`DQ3` and `DQ8` were originally on U6 (`VREFB3N0`) and R1 (`VREFB2N0`), and were
the two slowest write paths by **1.79 ns** against the other fourteen - all of
it in the pad output buffer, while output-enable timing on the same pads was
normal. The MAX 10 datasheet says why, in the pin capacitance notes: *"When VREF
pin is used as regular input or output, Fmax performance is reduced due to
higher pin capacitance."* Rev. 3A moves them: `DQ3` to T6, swapping with
`DTACK_MB` which runs at 7 MHz and does not care, and `DQ8` to R4, freed by
deleting `A12_SDRAM`. The write path went from +1.002 ns to +2.889 ns and the
bus is now uniform across all sixteen bits.
 
**3. The last 500 ps was placement, not logic.** Five rounds of register packing
took the worst setup path from -3.762 ns to -0.108, and then stopped working,
because by that point 72% of the critical path was routing - five LUTs scattered
across five logic array blocks on a die the Fitter reported as 1% utilised.
Sixteen Fitter seeds on the identical netlist spanned -0.391 to +0.362 ns.
Quartus Lite has no physical synthesis for MAX 10, so the placement seed is the
only handle, and it is pinned in the project file. **Re-sweep it after any
change that moves the critical path.**

A seed sweep is worth trying when the shortfall is smaller than the spread
between seeds. When it is not, the part is the problem: adding DMA to the
fast-RAM path on the C8G left a deficit that 48 seeds could not close, with the
whole distribution centred near -0.53 ns and a single outlier at -0.049. That is
what moved this board to the I7G. The sweep script now also refuses to run if
the pin assignments have gone missing, after a device change made through the
Quartus GUI silently deleted all 160 of them and produced a plausible-looking
set of numbers for a pinout that was not the board's.
 
Timing now closes on all three corners of the I7G (Slow 100 C +0.362,
Slow -40 C +0.825, Fast -40 C +3.463), with reads at +6.023 ns and writes at
+2.889 ns of margin, and no violated paths at any corner.

DMA into fast RAM is implemented and verified in simulation against the real
controller and a timing-checking memory model, so the Amiga's own bus masters
can read and write card RAM directly. The read pipeline depth is verified too,
which matters more than it sounds: if it were off by one, every fast RAM read
would return the previous word, and during bring-up that looks like faulty
memory rather than like a pipeline. It is wrong at 1 and at 3 and correct at 2.
R1, the 22 Ω series resistor on `CLK_SDRAM`, is sized for a 12 mA driver into a
50-60 Ω microstrip and is correct for either drive setting.
 
Full detail, the testbenches and the seed-sweep script are in the firmware
repository: <https://github.com/jbilander/SF2000-FW>
 
***
 
BOM Rev. 2B
---------
Designator  | Name/Value   | Package | Notes
-|-|-|-|
U1 | Voltage Regulator 3.3V, <br /> LM1117-3.3 or <br /> AMS1117-3.3 | SOT-223 | 3.3V 1A Low Drop-Out (LDO) Linear Voltage regulator
U2 | Voltage Regulator 4.3V, ABLIC S-1132B43-M5T1U or TPS73643DBVR | SOT-23-5 | 4.3V LDO Linear Voltage Regulator<br />[S-1132B43-M5T1U](https://www.digikey.com/en/products/detail/ablic-inc/S-1132B43-M5T1U/6112740)
U3 | Voltage Regulator 1.2V, TLV73312PDBVR | SOT-23-5 | 1.2V LDO Linear Voltage Regulator<br />[TLV73312PDBVR](https://www.digikey.com/en/products/detail/texas-instruments/TLV73312PDBVR/5022371)
U4,U5,U6 | Digital Bus Switch ICs 24-Bit FET, SN74CBT16211CDGGR or SN74CBT16811CDGGR | TSSOP-56 | FET Level-shifter <br />[SN74CBT16211CDGGR](https://www.digikey.com/en/products/detail/texas-instruments/SN74CBT16211CDGGR/864169) or <br />[SN74CBT16811CDGGR](https://www.digikey.com/en/products/detail/texas-instruments/sn74cbt16811cdggr/864186)
U7 | Dual XOR gate SN74LVC2G86DCUR | VSSOP-8_2.3x2mm_P0.5mm | Generates 7 MHz CLK from ~(CCK XOR CCKQ) <br />[SN74LVC2G86DCUR](https://www.digikey.com/en/products/detail/texas-instruments/sn74lvc2g86dcur/484697)
U8 | Efinix Trion T8 FPGA T8Q144C3 | LQFP-144_20x20mm_P0.5mm | FPGA - Field Programmable Gate Array, 7384 LE, 97 I/O <br />[T8Q144C3](https://www.digikey.com/en/products/detail/efinix-inc/t8q144c3/11591370)
U9 | W25Q16JVSNIQ 16 Mbit SPI NOR Flash memory | SOIC-8_3.9x4.9mm_P1.27mm (150-mil Narrow JEDEC SOIC) | [W25Q16JVSNIQ](https://www.digikey.com/en/products/detail/winbond-electronics/w25q16jvsniq/6193768) or [AT25SF161B-SSHD-T](https://www.digikey.com/en/products/detail/renesas-electronics-corporation/AT25SF161B-SSHD-T/14549318)
U10 | Motorola CPU MC68SEC000AA20 20MHz | QFP-64_14x14mm_Pitch0.8mm | [MC68SEC000AA20](https://shop.tvsat.com.pl/en_GB/searchquery/68sec000/1/phot/5?url=68sec000)
U11 | SST39LF802C-55-4C-EKE or SST39LF800A-55-4C-EKE | TSOP-I-48_18.4x12mm_P0.5mm | NOR Flash 3.0 to 3.6V 8Mbit Multi-Purpose Flash (for Kickstart) <br />[S39LF802C554CEKE](https://www.mouser.com/ProductDetail/579-S39LF802C554CEKE)<br />[S39LF800A554CEKE](https://www.digikey.com/en/products/detail/microchip-technology/SST39LF800A-55-4C-EKE/2297824)
U12 | 74AHCT14PW, Six Channel Schmitt Trigger Inverter | TSSOP-14_4.4x5mm_P0.65mm | [74AHCT14PW,118](https://www.digikey.com/en/products/detail/nexperia-usa-inc/74AHCT14PW-118/1229627) or <br />[SN74AHCT14PWR](https://www.digikey.com/en/products/detail/texas-instruments/SN74AHCT14PWR/276754)
U13 | NOR Flash SST39LF040-55-4C-NHE-T | PLCC-32 | NOR Flash 3.0 to 3.6V <br />[SST39LF040554CN](https://www.digikey.com/en/products/detail/microchip-technology/sst39lf040-55-4c-nhe-t/4080132) <br /> (or 39LF020, 39LF010)
U14,U15 | SRAM ISSI IS61WV20488FBLL-10TLI  | TSOP-44 | First 4 MB SRAM <br />High-Speed, Async, 2Mbx8, 10ns, 2.4v-3.6v, 44 Pin TSOP II, RoHS <br />[IS61WV20488FBLL-10TLI](https://www.mouser.com/ProductDetail/870-61W20488FBLL10TI)
U16,U17 | SRAM ISSI IS61WV20488FBLL-10TLI  | TSOP-44 | Second 4 MB (Optional) --"-- <br />
J1 | Goldfingers on PCB | ENIG | Order PCB with Goldfingers, ENIG and 45 degrees chamfered edge (or chamfer the edge yourself with a file)
J2 | CFGIN-header Two-Pin Header | 2.54mm pitch | Put a Jumper shunt here to activate autoconfig, or a CONFIGOUT-wire from other device to the right (pin 2) in this header.  
J3 | JTAG-header   | Dual row 2.54mm (2 x 5) Pin Male Header | 
J4 | JP-header JP2 | 2.00mm (2 x 1) Pin Male Header | Generate E-CLK (if internal 68k is removed from socket)
J5 | JP-header JP3 | 2.00mm (2 x 1) Pin Male Header | Rom overlay jumper
J6 | JP-header JP4 | 2.00mm (2 x 1) Pin Male Header | 4/8 MB SRAM Config
J7 | VCC/GND Two-Pin Header | 2.54mm pitch | VIN +5V <br /> used when programming FPGA standalone (card not installed in the Amiga). Be careful with orientation, check polarity BEFORE plugging-in a phone charger or similar here.
J8 | Sunrom Micro SD Card Holder | 9-pin Micro SD card slot connector | [Sunrom Micro-SD card holder](https://www.aliexpress.com/item/32802051702.html)
J9 | SD_LED header, Two-Pin Header | 2.54mm pitch | Driven by U12 inverter buffer when /SD_CS is being asserted. Connect to here in order to drive an external HDD-LED
J10 | SD_ACTIVE low signal, Right angle Single-Pin Header | 0.64 mm square pin angled | Driven by U12 inverter buffer when /SD_CS is being asserted. Connect to here in order to drive a [LED-board](https://github.com/jbilander/A500_IDE_LED_board) (Active low +5V-signal)
J11 | Rom-bank selector | 2.00mm (2 x 1) Pin Male Header | Select first or second bank, address line A15 (pin 3) on U13 (SST39LF040)
J12 | CLOCKPORT-header | 2.00mm 22-Pin (2x11) Pin Male Header | Caution: This header is +5V levels. Be careful with orientation.
J13 | JP-header JP1 | 2.54mm (2 x 1) Pin Male Header | 7 MHz / Turbo selector
X1 | Crystal Oscillator 20 MHz | Oscillator_7.0x5.0mm |
R1 | 33 Ω Resistor | 0805 | Damping resistor for 20 MHz clock-signal coming from X1 oscillator
R2 | 33 Ω Resistor | 0805 | Damping resistor for 7 MHz clock-signal coming from U7 (SN74LVC2G86DCUR)
R3 | 33 Ω Resistor | 0805 | Damping resistor for CLKCPU clock-signal coming from FPGA pin 33
R4 | ~220 Ω Resistor | 0805 | Series resistor for SD_LED header J9, adjust R-value to your type of LED and preferred brightness
R5 | 10k Ω Resistor | 0805 | Pull-up resistor for /FLASH_OE to 3V3
R6 | 10k Ω Resistor | 0805 | Pull-up resistor for JP2 to 3V3
R7 | 10k Ω Resistor | 0805 | Pull-up resistor for /CFGIN to 5V
R8 | 100k Ω Resistor | 0805 | Pull-up resistor for CRESET_N to 3V3
RN1-RN6 | Resistor pack 10k Ω (CAY16-103J4LF) | 1206 | [CAY16-103J4LF](https://www.digikey.com/en/products/detail/bourns-inc/cay16-103j4lf/431579)
C1 | Polarized Electrolytic Capacitor 100uF | CP_Elec_6.3x7.7 mm | [Wurth SMD WCAP-AS5H 100uF](https://www.digikey.com/en/products/detail/w%C3%BCrth-elektronik/865230245004/5727885)
C2 | Polarized Electrolytic Capacitor 22uF | CP_Elec_5x5.8 mm | [Wurth SMD WCAP-AS5H 22uF](https://www.digikey.com/en/products/detail/w%C3%BCrth-elektronik/865230342002/5727846)
C3-C7 | Ceramic Capacitor 10uF | 1206 |
C8 | Ceramic Capacitor 2.2uF | 1206 |
C9 | Ceramic Capacitor 0.47uF = 470 nF | 1206 |
C10-C39 | Ceramic Capacitor 0.1uF = 100nF | 0805 | 
C40-C54 | Capacitor 0.01uF = 10nF | 0805 |
 
***
 
BOM Rev. 1B
---------
Designator  | Name/Value   | Package | Notes
-|-|-|-|
U1 | Voltage Regulator 3.3V, <br /> LM1117-3.3 or <br /> AMS1117-3.3 | SOT-223 | 3.3V 1A Low Drop-Out (LDO) Voltage regulator. https://www.aliexpress.com/item/32869037691.html
U2 | Voltage Regulator 4.3V, TPS73643DBVR or <br /> ABLIC S-1200B43-M5T1U or <br /> MIC5205YM5-TR ADJ (with R1,R2 and C7 populated) | SOT-23-5 | 4.3V LDO Voltage Regulator<br />* [TPS73643DBVR](https://www.mouser.com/ProductDetail/595-TPS73643DBVR) <br />* [S-1132B43-M5T1U](https://www.mouser.com/ProductDetail/628-S-1132B43-M5T1G) <br />* [MIC5205YM5-TR](https://www.mouser.com/ProductDetail/Microchip-Technology-Atmel/MIC5205YM5-TR?qs=U6T8BxXiZAUCsfGqlmZYIw%3D%3D) (Adjustable, populate R1,R2,C7)
U3 | Inverter Schmitt Trigger 74LVC2G14GV,125 | TSOP-6/SOT457/SC-74 | * [LVC2G14GV125](https://www.mouser.com/ProductDetail/771-LVC2G14GV125)
U4,U5,U6 | Digital Bus Switch ICs 24-Bit FET, SN74CBT16211ADGGR | TSSOP-56 | FET Level-shifter <br /> * [SN74CBT16211ADGGR](https://www.mouser.com/ProductDetail/595-SNCBT16211ADGGR) <br /> * [SN74CBT16811CDGG](https://www.mouser.com/ProductDetail/595-SN74CBT16811CDGG)
U7 | XNOR gate w/ Schmitt Trigger SN74AUP1T87DCKR |TSSOP-5/SC-70-5/SOT-353-1 | Generates 7 MHz CLK from CCK XNOR CCKQ <br /> * [SN74AUP1T87DCKR](https://www.mouser.com/ProductDetail/595-SN74AUP1T87DCKR)
U8 | Gowin FPGA GW1N-UV9LQ144C6/I5 | LQFP-144 | FPGA - Field Programmable Gate Array, 8640 LE, 120 I/O <br /> * [GW1N-UV9LQ144C6/I5](https://www.mouser.com/ProductDetail/192-GW1NUV9LQ144C6I5)
U9 | Motorola CPU MC68SEC000AA20 | QFP-64 | MPU 32-bit 20MHz <br /> Contact Eriond to buy a NOS CPU for a reasonable price
U10,U11 | SRAM ISSI IS61WV20488FBLL-10TLI  | TSOP-44 | First 4 MB SRAM <br />High-Speed, Async, 2Mbx8, 10ns, 2.4v-3.6v, 44 Pin TSOP II, RoHS <br /> * [61W20488FBLL10TI](https://eu.mouser.com/ProductDetail/870-61W20488FBLL10TI)
U12,U13 | SRAM ISSI IS61WV20488FBLL-10TLI  | TSOP-44 | Second 4 MB (Optional) --"-- <br />
U14 | NOR Flash SST39LF040-55-4C-NHE-T | PLCC-32 | NOR Flash 3.0 to 3.6V (For Oktagon/Oktapus. IDE-driver) <br /> * [SST39LF040554CN](https://www.mouser.com/ProductDetail/579-SST39LF040554CN) <br /> (or 39LF020, 39LF010)
U15 | SST39LF802C-55-4C-EKE | TSOP-48 | NOR Flash 3.0 to 3.6V 8Mbit Multi-Purpose Flash (for Kickstart) <br /> * [S39LF802C554CEKE](https://www.mouser.com/ProductDetail/579-S39LF802C554CEKE)
U16,U17,U18 | Bus Transceiver 74LVC245APW,118  | TSSOP-20 | * [74LVC245APW-T](https://www.mouser.com/ProductDetail/771-74LVC245APW-T)
J1 | Goldfingers on PCB | ENIG | Order PCB with Goldfingers, ENIG and 45 degrees chamfered edge (or chamfer the edge yourself)
J2 | JTAG-header | Dual row 2.54mm (2 x 5) Pin Male Header Strip | <a href="images/SF2000_JTAG_pinout.jpg"><img src="images/SF2000_JTAG_pinout.jpg" width="201" height="166"></a>
J3 | JP-header JP2,JP3,JP4 | Dual row 2.00mm (2 x 3) Pin Male Header Strip | Turbo speed selector
J4 | JP-header JP5 | 2.00mm (2 x 1) Pin Male Header | Generate E-CLK (if internal 68k is removed from socket)
J5 | IDE/ATA-header | 2.00mm 44-Pin (2x22 Pin) Straight Male Shrouded PCB Box header IDC Socket | For A2000: <br /> * [Shrouded header](https://www.aliexpress.com/item/1720053014.html) <br />For A500 internal mount a right angled female header can be used (2x25 and cut down to 2x22): <br /> * [Right Angle Female Connector](https://www.aliexpress.com/item/4001286548060.html)
J6 | Sunrom Micro SD Card Holder | 9-pin Micro SD card slot connector | * [Sunrom Micro-SD card holder](https://www.aliexpress.com/item/32802051702.html)
J7 | VCC/GND Two-Pin Header 2.54mm pitch | 2.54mm pitch | VIN +5V <br /> used when programming FPGA standalone (card not installed in the Amiga). Be careful with orientation, check polarity BEFORE plugging-in a phone charger or similar here.
J8 | JP-header JP6 | 2.00mm (2 x 1) Pin Male Header | 4/8 MB SRAM Config
J9,J10 | JP-header JP7,JP8 | 2.00mm (2 x 2) Pin Male Header | JP7 Autoboot IDE OFF/ON Selector, JP8 Oktagon/Oktapus. IDE-driver Selector
J11 | LED Two-Pin Header 2.54mm pitch | 2.54mm pitch | Driven by U3 inverter buffer when /Active on IDE is being asserted. Connect to here to drive an external HDD-LED
J12 | /Active signal, Single-Pin Header 2.54mm | 2.54mm pitch | /Active signal from IDE. Connect from here to a <br /> * [LED-board](https://github.com/jbilander/A500_IDE_LED_board) 
J13 | Pmod Type 2A (SPI) Female header, 12-Pin (2x6) | 2.54mm pitch | <a href="images/SF2000_Pmod_pinout.jpg"><img src="images/SF2000_Pmod_pinout.jpg" width="177" height="125"></a> For connecting SPI peripherals. <br /> * [Right-Angled](https://www.aliexpress.com/item/1005003223096006.html) (A2000) or <br /> * [Straight](https://www.aliexpress.com/item/1005003335405213.html) (A500) to not interfere with [RGBtoHDMI-adapter](https://github.com/jbilander/A500_RGBtoHDMI) inside A500
R1 | 1.2k Ω Resistor | 0805 | Feedback resistor, Only populate if U2 is of ADJ-ustable type (e.g. MIC5205YM5-TR)
R2 | 3k Ω Resistor | 0805 | Feedback resistor, Only populate if U2 is of ADJ-ustable type (e.g. MIC5205YM5-TR)
R3 | 10k Ω Resistor | 0805 | Pull-up resistor for /CFGIN (5V-side)
R4 | 10k Ω Resistor | 0805 | Pull-up resistor in RC-debounce circuit
R5 | 10k Ω Resistor | 0805 | Series resistor in RC-debounce circuit
R6 | ~220 Ω Resistor | 0805, 200 mW | Series resistor for IDE-LED header J11, adjust R-value to your type of LED and preferred brightness
R7 | 1k Ω Resistor | 0805 | Pull-down resistor for IDE_IRQ
R8 | 4.7k Ω Resistor | 0805 | Pull-up resistor for IDE_IORDY
R9 | 10k Ω Resistor | 0805 | Pull-up resistor for JP6
R10 | 1k Ω Resistor | 0805 | Pull-down resistor for MODE0 (Gowin FPGA boot/configure from embFlash)
R11 | 1k Ω Resistor | 0805 | Pull-down resistor for MODE1 (Gowin FPGA boot/configure from embFlash)
R12 | 10k Ω Resistor | 0805 | Pull-up resistor for RECONFIG_N (Gowin FPGA) and /SPI_CS (in J13 Pmod-header)
R13 | 10k Ω Resistor | 0805 | Pull-up resistor for /ACTIVE (IDE)
RN1-RN2,RN5 | Resistor pack 10k Ω (CAY16-103J4LF) | 1206 | * [CAY16-103J4LF](https://www.mouser.com/ProductDetail/652-CAY16-103J4LF) Pull-up resistors.
RN3-RN4 | Resistor pack 10k Ω (CAY16-103J4LF) or 4.7k (CAY16-4701F4LF) | 1206 | * [CAY16-4701F4LF](https://www.mouser.com/ProductDetail/652-CAY16A-4701F4LF) Pull-up resistors for SD0-SD3,SD_CD,SD_CMD,JP7,JP8
C1-C2 | Capacitor 10uF | 1206 |
C3 | Capacitor 0.1uF = 100nF | 0805 |
C4 | Polarized Capacitor 100uF | CP_Elec_6.3x7.7 | * [Wurth SMD WCAP-AS5H 100uF](https://www.mouser.com/ProductDetail/710-865230245004)
C5 | Polarized Capacitor 22uF | CP_Elec_5x5.8 | * [Wurth SMD WCAP-AS5H 22uF](https://www.mouser.com/ProductDetail/710-865230342002)
C6 | Capacitor 10uF to 0.22uF | 1206 | Check datasheet for U2 what is suitable here.
C7 | Capacitor 0.33uF = 330nF | 1206 | (Not needed if U2 is TPS73643DBVR, check your U2-datasheet)
C8 | Capacitor 10uF | 1206 |
C9-C25 | Capacitor 0.1uF = 100nF | 0805 | C24 capacitor in RC-debounce circuit
C26-C27 | Capacitor 10uF | 1206 |
C28-C46 | Capacitor 0.01uF = 10nF | 0805 |
 
***
 
A SF2000 shared shopping cart with most of the stuff in the list, no 3V3-regulator though and not all birdseed (passives):
https://www.mouser.com/ProjectManager/ProjectDetail.aspx?AccessID=fdb374e26b
 
***
 
The FPGA used in this Accelerator board, please note it has to be the Voltage `UV` version because of 3.3V is being used for all VCC/VCCIO on the Accelerator:
<br />
<a href="images/SF2000_FPGA_GW1N-UV9LQ144.png">
<img src="images/SF2000_FPGA_GW1N-UV9LQ144.png" width="640" height="270">
</a>
 
***
 
### Ordering details (JLCPCB):
 
<a href="images/SF2000_JLCPCB_ordering_pic1.png">
<img src="images/SF2000_JLCPCB_ordering_pic1.png" width="574" height="442">
</a>
<br />
<a href="images/SF2000_JLCPCB_ordering_pic2.png">
<img src="images/SF2000_JLCPCB_ordering_pic2.png" width="386" height="220">
</a>
<a href="images/SF2000_pic5.png">
<img src="images/SF2000_pic5.png" width="357" height="220">
</a>
***
### MC68SEC000 
 
The SF2000 is based on the MC68SEC000 CPU <br />
https://www.nxp.com/docs/en/product-brief/MC68SEC000.pdf <br />
<a href="images/SF2000_pic6.jpg">
<img src="images/SF2000_pic6.jpg" width="512" height="384">
</a>
<br />
You can contact Eriond, https://github.com/eriond (over at A314 or Retro Tinkering or SUGA (Swedish User Group Amiga) discord) to buy a NOS MC68SEC000 at a reasonable price.
 
***
 
### Installing in A500 or A2000:
 
Internal A500 installation with this adapter: <br />
https://github.com/jbilander/A500_Edge_Expansion_adapter
<br />
<a href="images/SF2000_pic7.jpg">
<img src="images/SF2000_pic7.jpg" width="512" height="384">
</a>
<br />
<a href="images/SF2000_pic8.jpg">
<img src="images/SF2000_pic8.jpg" width="256" height="192">
</a>
<a href="images/SF2000_pic9.jpg">
<img src="images/SF2000_pic9.jpg" width="256" height="192">
</a>
<br />
<a href="images/SF2000_pic10.jpg">
<img src="images/SF2000_pic10.jpg" width="256" height="192">
</a>
<a href="images/SF2000_pic11.jpg">
<img src="images/SF2000_pic11.jpg" width="256" height="192">
</a>
 
External A500 installation with this adapter: <br />
https://github.com/jbilander/POC86
<br />
<a href="images/SF2000_pic12.jpg">
<img src="images/SF2000_pic12.jpg" width="512" height="384">
</a>
<br />
<a href="images/SF2000_pic14.jpg">
<img src="images/SF2000_pic14.jpg" width="512" height="384">
</a>
<br />
<a href="images/SF2000_pic15.jpg">
<img src="images/SF2000_pic15.jpg" width="256" height="192">
</a>
<a href="images/SF2000_pic16.jpg">
<img src="images/SF2000_pic16.jpg" width="256" height="192">
</a>
 
### A2000 Co-pro slot:<br />
<a href="images/SF2000_pic13.jpg">
<img src="images/SF2000_pic13.jpg" width="512" height="384">
</a>
***
 
### Building
 
Follow the dots to get the correct orientation of the chips when soldering, don't rely on the silkscreen text.
<br />
<a href="images/SF2000_pic17.jpg">
<img src="images/SF2000_pic17.jpg" width="375" height="345">
</a>
<br />
You can solder the 3V3 LDO and the FPGA first and then check that you can communicate via JTAG programming a simple LED-blink example or similar. +5V you can take from a USB phone-charger or similar, check polarity before you plug it in.
<br />
<a href="images/SF2000_pic18.jpg">
<img src="images/SF2000_pic18.jpg" width="512" height="384">
</a>
<br />
Make sure you populate the 4V3 LDO like this if you are using `TPS73643DBVR` or `ABLIC S-1200B43-M5T1U`, populating R1,R2,C7 is only for a ADJ-regulator to achieve 4V3.
<br />
<a href="images/SF2000_pic19.jpg">
<img src="images/SF2000_pic19.jpg" width="512" height="384">
</a>
<a href="images/SF2000_pic20.jpg">
<img src="images/SF2000_pic20.jpg" width="512" height="384">
</a>
<br />
<a href="images/SF2000_pic21.jpg">
<img src="images/SF2000_pic21.jpg" width="256" height="192">
</a>
<a href="images/SF2000_pic22.jpg">
<img src="images/SF2000_pic22.jpg" width="256" height="192">
</a>
<br />
For A2000 and ribbon cable use you can solder a 44 pin IDE-header like this:
<br />
<a href="images/SF2000_pic23.jpg">
<img src="images/SF2000_pic23.jpg" width="256" height="192">
</a>
<a href="images/SF2000_pic24.jpg">
<img src="images/SF2000_pic24.jpg" width="256" height="192">
</a>
 
***
 
### Performance
 
Some MC68SEC000 can be overclocked to 42 MHz and running with only one wait state for the IDE/ATA interface we can reach really good performance:
<br />
<a href="images/SF2000_pic25.jpg">
<img src="images/SF2000_pic25.jpg" width="256" height="192">
</a>
<a href="images/SF2000_pic26.jpg">
<img src="images/SF2000_pic26.jpg" width="256" height="192">
</a>
<br />
Flashing a ROM (in this case 3.1.4) to the FlashROM chip U15 (using LIV2's excellent sfflash-tool) and closing JP9 even better performance can be achieved:
<br />
<br />
Demo video: <br />
https://drive.google.com/file/d/1dCBK24LUC5VLB2dshrW_5n82D2emHB5-/view?usp=sharing
<br />
<br />
<a href="images/SF2000_pic27.jpg">
<img src="images/SF2000_pic27.jpg" width="256" height="192">
</a>
<a href="images/SF2000_pic28.jpg">
<img src="images/SF2000_pic28.jpg" width="256" height="192">
</a>
<br />
<a href="images/SF2000_pic29.jpg">
<img src="images/SF2000_pic29.jpg" width="256" height="192">
</a>
<a href="images/SF2000_pic30.jpg">
<img src="images/SF2000_pic30.jpg" width="256" height="192">
</a>
<br />
<br />
But for running more stable a few wait states can be added to the IDE/ATA, <br /> 
https://github.com/jbilander/SF2000-FW/blob/main/rtl/ata.v#L56 <br />
resulting in a bit slower IDE:
<br />
<br />
<a href="images/SF2000_pic31.jpg">
<img src="images/SF2000_pic31.jpg" width="512" height="384">
</a>
<br />
<br />
JTAG-header description:
<br />
<a href="images/SF2000_JTAG_pinout_desciption.jpg">
<img src="images/SF2000_JTAG_pinout_desciption.jpg" width="505" height="303">
</a>
 
 
***
 
Happy Hackin' 
 
***
 
[![CC BY-SA 4.0][cc-by-sa-shield]][cc-by-sa]
 
This work is licensed under a
[Creative Commons Attribution-ShareAlike 4.0 International License][cc-by-sa].
 
[![CC BY-SA 4.0][cc-by-sa-image]][cc-by-sa]
 
[cc-by-sa]: http://creativecommons.org/licenses/by-sa/4.0/
[cc-by-sa-image]: https://licensebuttons.net/l/by-sa/4.0/88x31.png
[cc-by-sa-shield]: https://img.shields.io/badge/License-CC%20BY--SA%204.0-lightgrey.svg
