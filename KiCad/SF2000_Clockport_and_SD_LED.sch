EESchema Schematic File Version 4
EELAYER 30 0
EELAYER END
$Descr A4 11693 8268
encoding utf-8
Sheet 4 7
Title ""
Date ""
Rev ""
Comp ""
Comment1 ""
Comment2 ""
Comment3 ""
Comment4 ""
$EndDescr
$Comp
L Connector_Generic:Conn_02x11_Odd_Even J12
U 1 1 694B1E3E
P 2650 3150
F 0 "J12" H 2700 3867 50  0000 C CNN
F 1 "Conn_02x11_Odd_Even" H 2700 3776 50  0000 C CNN
F 2 "Connector_PinHeader_2.00mm:PinHeader_2x11_P2.00mm_Vertical" H 2650 3150 50  0001 C CNN
F 3 "~" H 2650 3150 50  0001 C CNN
	1    2650 3150
	1    0    0    -1  
$EndComp
Text GLabel 2450 2650 0    50   Input ~ 0
GND
Text GLabel 2950 2650 2    50   Input ~ 0
+5VDC
Text GLabel 2450 3650 0    50   Input ~ 0
GND
Text GLabel 2950 3650 2    50   Input ~ 0
CP_RST
Text Notes 2500 2350 0    50   ~ 0
CLOCKPORT
Text GLabel 2950 3050 2    50   Input ~ 0
CP_A4
Text GLabel 2450 3150 0    50   Input ~ 0
CP_A3
Text GLabel 2950 3150 2    50   Input ~ 0
CP_A2
Text GLabel 2450 3050 0    50   Input ~ 0
CP_A5
Text GLabel 2950 3550 2    50   BiDi ~ 0
CP_D0
Text GLabel 2450 3550 0    50   BiDi ~ 0
CP_D1
Text GLabel 2950 3450 2    50   BiDi ~ 0
CP_D2
Text GLabel 2450 3450 0    50   BiDi ~ 0
CP_D3
Text GLabel 2950 3350 2    50   BiDi ~ 0
CP_D4
Text GLabel 2450 3250 0    50   BiDi ~ 0
CP_D7
Text GLabel 2950 3250 2    50   BiDi ~ 0
CP_D6
Text GLabel 2450 3350 0    50   BiDi ~ 0
CP_D5
Text GLabel 2450 2850 0    50   Input ~ 0
CP_RTC_CS
Text GLabel 2950 2850 2    50   Input ~ 0
CP_RTC_DS
Text GLabel 2450 2950 0    50   Input ~ 0
CP_IORD
Text GLabel 2950 2950 2    50   Input ~ 0
CP_IOWR
Text GLabel 2950 2750 2    50   Input ~ 0
CP_CS
Text GLabel 4300 2200 1    50   Input ~ 0
+5VDC
Text GLabel 4300 2600 3    50   Input ~ 0
CP_INT6
Text GLabel 4200 2600 3    50   Input ~ 0
CP_RTC_CS
Text GLabel 4100 2600 3    50   Input ~ 0
CP_RTC_DS
$Comp
L Device:R_Pack04 RN6
U 1 1 680E7107
P 4200 2400
F 0 "RN6" H 4388 2446 50  0000 L CNN
F 1 "10k_Pack04" H 4388 2355 50  0000 L CNN
F 2 "SF2000:RESCAF80P320X160X60-8N" V 4475 2400 50  0001 C CNN
F 3 "~" H 4200 2400 50  0001 C CNN
	1    4200 2400
	1    0    0    -1  
$EndComp
Wire Wire Line
	4100 2200 4200 2200
Connection ~ 4200 2200
Wire Wire Line
	4200 2200 4300 2200
Text GLabel 2450 2750 0    50   Output ~ 0
CP_INT6
Text Notes 1900 3850 0    50   ~ 0
Caution: This header is +5V logic levels.
Wire Notes Line
	1800 2200 1800 3900
Wire Notes Line
	1800 3900 3600 3900
Wire Notes Line
	3600 3900 3600 2200
Wire Notes Line
	1800 2200 3600 2200
Text GLabel 5550 5150 0    50   Input ~ 0
CP_CS_3V3
$Comp
L SF2000:74LVC8T245PW,118 U14
U 1 1 6AF422B4
P 6250 3100
F 0 "U14" H 6250 3915 50  0000 C CNN
F 1 "74LVC8T245PW,118" H 6250 3824 50  0000 C CNN
F 2 "Package_SO:TSSOP-24_4.4x7.8mm_P0.65mm" H 6800 3750 50  0001 L CNN
F 3 "https://assets.nexperia.com/documents/data-sheet/74LVC_LVCH8T245.pdf" H 6800 3650 50  0001 L CNN
	1    6250 3100
	1    0    0    -1  
$EndComp
Text GLabel 7050 2600 2    50   Input ~ 0
+5VDC
Wire Wire Line
	6950 2550 7050 2550
Wire Wire Line
	6950 2650 7050 2650
Wire Wire Line
	7050 2550 7050 2650
Text GLabel 6950 3650 2    50   Input ~ 0
GND
Text GLabel 5550 2550 0    50   Input ~ 0
3V3
$Comp
L SF2000:74LVC8T245PW,118 U15
U 1 1 6AF47162
P 6250 4800
F 0 "U15" H 6250 5615 50  0000 C CNN
F 1 "74LVC8T245PW,118" H 6250 5524 50  0000 C CNN
F 2 "Package_SO:TSSOP-24_4.4x7.8mm_P0.65mm" H 6800 5450 50  0001 L CNN
F 3 "https://assets.nexperia.com/documents/data-sheet/74LVC_LVCH8T245.pdf" H 6800 5350 50  0001 L CNN
	1    6250 4800
	1    0    0    -1  
$EndComp
Text GLabel 5400 4300 0    50   Input ~ 0
3V3
Wire Wire Line
	6950 4250 7100 4250
Wire Wire Line
	6950 4350 7100 4350
Wire Wire Line
	7100 4250 7100 4350
Text GLabel 5150 2650 0    50   Input ~ 0
CP_D_DIR
Text GLabel 5450 3600 0    50   Input ~ 0
GND
Text GLabel 5450 5300 0    50   Input ~ 0
GND
Wire Wire Line
	5550 3550 5450 3550
Wire Wire Line
	5550 3650 5450 3650
Wire Wire Line
	5450 3550 5450 3650
Wire Wire Line
	5550 5250 5450 5250
Wire Wire Line
	5550 5350 5450 5350
Wire Wire Line
	5450 5250 5450 5350
Text GLabel 6950 5350 2    50   Input ~ 0
GND
Text GLabel 5550 2850 0    50   BiDi ~ 0
CP_D1_3V3
Text GLabel 5550 2950 0    50   BiDi ~ 0
CP_D2_3V3
Text GLabel 5550 3050 0    50   BiDi ~ 0
CP_D3_3V3
Text GLabel 5550 3150 0    50   BiDi ~ 0
CP_D4_3V3
Text GLabel 5550 3250 0    50   BiDi ~ 0
CP_D5_3V3
Text GLabel 5550 3350 0    50   BiDi ~ 0
CP_D6_3V3
Text GLabel 5550 3450 0    50   BiDi ~ 0
CP_D7_3V3
Text GLabel 4000 2600 3    50   Input ~ 0
CP_RST
Wire Wire Line
	4100 2200 4000 2200
Connection ~ 4100 2200
Text GLabel 6950 5250 2    50   Output ~ 0
CP_CS
Text GLabel 6950 5050 2    50   Output ~ 0
CP_IORD
Text GLabel 6950 4950 2    50   Output ~ 0
CP_IOWR
Text GLabel 5550 4950 0    50   Input ~ 0
CP_IORD_3V3
Text GLabel 5550 4850 0    50   Input ~ 0
CP_IOWR_3V3
Text GLabel 6950 4850 2    50   Output ~ 0
CP_A5
Text GLabel 6950 4650 2    50   Output ~ 0
CP_A3
Text GLabel 6950 4750 2    50   Output ~ 0
CP_A4
Text GLabel 6950 4550 2    50   Output ~ 0
CP_A2
Text GLabel 5550 4750 0    50   Input ~ 0
CP_A5_3V3
Text GLabel 5550 4550 0    50   Input ~ 0
CP_A3_3V3
Text GLabel 5550 4650 0    50   Input ~ 0
CP_A4_3V3
Text GLabel 5550 2750 0    50   BiDi ~ 0
CP_D0_3V3
Text GLabel 6950 2950 2    50   BiDi ~ 0
CP_D1
Text GLabel 6950 3050 2    50   BiDi ~ 0
CP_D2
Text GLabel 6950 3150 2    50   BiDi ~ 0
CP_D3
Text GLabel 6950 3250 2    50   BiDi ~ 0
CP_D4
Text GLabel 6950 3350 2    50   BiDi ~ 0
CP_D5
Text GLabel 6950 3450 2    50   BiDi ~ 0
CP_D6
Text GLabel 6950 3550 2    50   BiDi ~ 0
CP_D7
Text GLabel 6950 2850 2    50   BiDi ~ 0
CP_D0
Wire Wire Line
	4100 3600 4200 3600
Connection ~ 4100 3600
Wire Wire Line
	4000 3600 4100 3600
$Comp
L Device:R_Pack04 RN?
U 1 1 6AE31D87
P 4200 3800
AR Path="/62892CF3/6AE31D87" Ref="RN?"  Part="1" 
AR Path="/621DFEC4/6AE31D87" Ref="RN?"  Part="1" 
AR Path="/620D263D/6AE31D87" Ref="RN?"  Part="1" 
AR Path="/627A6500/6AE31D87" Ref="RN5"  Part="1" 
F 0 "RN5" H 4388 3846 50  0000 L CNN
F 1 "10k_Pack04" H 4388 3755 50  0000 L CNN
F 2 "SF2000:RESCAF80P320X160X60-8N" V 4475 3800 50  0001 C CNN
F 3 "~" H 4200 3800 50  0001 C CNN
	1    4200 3800
	1    0    0    -1  
$EndComp
Text GLabel 4300 3600 1    50   Input ~ 0
SS_W25Q16
Connection ~ 3250 4750
Wire Wire Line
	3300 4750 3250 4750
Wire Wire Line
	1850 4400 3250 4400
Wire Wire Line
	3200 4750 3250 4750
Wire Wire Line
	1850 4950 2200 4950
Wire Wire Line
	1850 4400 1850 4950
Wire Wire Line
	3250 4750 3250 4400
$Comp
L SF2000:74HCT2G14GV,125 U12
U 1 1 6B0CC1BF
P 2700 4850
F 0 "U12" H 2700 5215 50  0000 C CNN
F 1 "74HCT2G14GV,125" H 2700 5124 50  0000 C CNN
F 2 "Package_SO:TSOP-6_1.65x3.05mm_P0.95mm" H 3050 5050 50  0001 L CNN
F 3 "https://assets.nexperia.com/documents/data-sheet/74HC_HCT2G14.pdf" H 3050 4950 50  0001 L CNN
	1    2700 4850
	1    0    0    -1  
$EndComp
Wire Wire Line
	3200 4850 4200 4850
Text GLabel 3200 4950 2    50   Output ~ 0
SD_ACTIVE
Text GLabel 2200 4750 0    50   Input ~ 0
SD_CS
$Comp
L Device:C C?
U 1 1 683D3421
P 4200 5000
AR Path="/683D3421" Ref="C?"  Part="1" 
AR Path="/620D263D/683D3421" Ref="C?"  Part="1" 
AR Path="/627A6500/683D3421" Ref="C45"  Part="1" 
F 0 "C45" H 4250 5100 50  0000 L CNN
F 1 "0.1uF" H 4200 4900 50  0000 L CNN
F 2 "Capacitor_SMD:C_0603_1608Metric_Pad1.08x0.95mm_HandSolder" H 4238 4850 50  0001 C CNN
F 3 "~" H 4200 5000 50  0001 C CNN
	1    4200 5000
	1    0    0    -1  
$EndComp
Text GLabel 3300 4750 2    50   Output ~ 0
SD_LED
Text GLabel 4200 5150 3    50   Input ~ 0
GND
Text GLabel 3900 4850 1    50   Input ~ 0
+5VDC
Text GLabel 2200 4850 0    50   Input ~ 0
GND
Text Notes 1900 5200 0    50   ~ 0
Caution: These signals are +5V logic levels.
Wire Wire Line
	6950 2750 7700 2750
Wire Wire Line
	7700 2750 7700 2600
$Comp
L Device:R_Small R?
U 1 1 6B25571D
P 7700 2500
AR Path="/6B25571D" Ref="R?"  Part="1" 
AR Path="/6AFE5B10/6B25571D" Ref="R?"  Part="1" 
AR Path="/627A6500/6B25571D" Ref="R25"  Part="1" 
F 0 "R25" H 7500 2500 50  0000 L CNN
F 1 "10k" H 7750 2500 50  0000 L CNN
F 2 "Resistor_SMD:R_0603_1608Metric_Pad0.98x0.95mm_HandSolder" H 7700 2500 50  0001 C CNN
F 3 "~" H 7700 2500 50  0001 C CNN
	1    7700 2500
	-1   0    0    1   
$EndComp
Text GLabel 7700 2350 1    50   Input ~ 0
3V3
Wire Wire Line
	7700 2400 7700 2350
$Comp
L SF2000:74LVC1G07SE-7 U18
U 1 1 6B1CF968
P 2700 6000
F 0 "U18" H 2700 6365 50  0000 C CNN
F 1 "74LVC1G07SE-7" H 2700 6274 50  0000 C CNN
F 2 "SF2000:SOT65P210X110-5N" H 3050 6200 50  0001 L CNN
F 3 "" H 3050 6100 50  0001 L CNN
	1    2700 6000
	1    0    0    -1  
$EndComp
Text GLabel 3200 6000 2    50   Input ~ 0
3V3
Text GLabel 2200 6100 0    50   Input ~ 0
GND
Text GLabel 3200 5900 2    50   Output ~ 0
CP_RST
$Comp
L Device:R_Small R?
U 1 1 6B1E1F28
P 1900 5800
AR Path="/6B1E1F28" Ref="R?"  Part="1" 
AR Path="/6AFE5B10/6B1E1F28" Ref="R?"  Part="1" 
AR Path="/627A6500/6B1E1F28" Ref="R28"  Part="1" 
F 0 "R28" H 1700 5800 50  0000 L CNN
F 1 "1k" H 1950 5800 50  0000 L CNN
F 2 "Resistor_SMD:R_0603_1608Metric_Pad0.98x0.95mm_HandSolder" H 1900 5800 50  0001 C CNN
F 3 "~" H 1900 5800 50  0001 C CNN
	1    1900 5800
	-1   0    0    1   
$EndComp
Wire Wire Line
	1900 5700 1900 5650
Wire Wire Line
	2200 6000 1900 6000
Wire Wire Line
	1900 6000 1900 5900
Wire Wire Line
	1900 6000 1550 6000
Connection ~ 1900 6000
Text GLabel 1550 6000 0    50   Input ~ 0
CP_RESET
Text GLabel 1900 5650 1    50   Input ~ 0
GND
Wire Wire Line
	5550 4250 5400 4250
Wire Wire Line
	5550 4350 5400 4350
Wire Wire Line
	5400 4250 5400 4350
Text GLabel 5550 4450 0    50   Input ~ 0
CP_A2_3V3
Text GLabel 7100 4300 2    50   Input ~ 0
+5VDC
Text GLabel 7700 3600 2    50   Input ~ 0
CP_BUF_OE
Wire Wire Line
	6950 4450 7700 4450
Wire Wire Line
	7700 4450 7700 2750
Connection ~ 7700 2750
Text GLabel 4000 3600 1    50   Input ~ 0
+5VDC
Text GLabel 4000 4000 3    50   Input ~ 0
CP_CS
Text GLabel 4100 4000 3    50   Input ~ 0
CP_IORD
Text GLabel 4200 4000 3    50   Input ~ 0
CP_IOWR
Text GLabel 6950 5150 2    50   Output ~ 0
CP_RTC_CS
Text GLabel 5550 5050 0    50   Input ~ 0
CP_RTC_CS_3V3
Text GLabel 4300 4000 3    50   Input ~ 0
3V3
$Comp
L Device:R_Small R?
U 1 1 6B2AE8D3
P 5250 2350
AR Path="/6B2AE8D3" Ref="R?"  Part="1" 
AR Path="/6AFE5B10/6B2AE8D3" Ref="R?"  Part="1" 
AR Path="/627A6500/6B2AE8D3" Ref="R29"  Part="1" 
F 0 "R29" H 5050 2350 50  0000 L CNN
F 1 "10k" H 5300 2350 50  0000 L CNN
F 2 "Resistor_SMD:R_0603_1608Metric_Pad0.98x0.95mm_HandSolder" H 5250 2350 50  0001 C CNN
F 3 "~" H 5250 2350 50  0001 C CNN
	1    5250 2350
	-1   0    0    1   
$EndComp
Wire Wire Line
	5250 2250 5250 2200
Text GLabel 5250 2200 1    50   Input ~ 0
GND
Wire Wire Line
	5250 2450 5250 2650
Wire Wire Line
	5250 2650 5550 2650
Wire Wire Line
	5250 2650 5150 2650
Connection ~ 5250 2650
$EndSCHEMATC
