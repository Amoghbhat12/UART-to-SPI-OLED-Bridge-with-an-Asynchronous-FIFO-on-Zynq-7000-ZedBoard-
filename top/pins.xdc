# LEDs (3.3V bank)
set_property -dict { PACKAGE_PIN T22 IOSTANDARD LVCMOS33 } [get_ports {LED[0]}]
set_property -dict { PACKAGE_PIN T21 IOSTANDARD LVCMOS33 } [get_ports {LED[1]}]
set_property -dict { PACKAGE_PIN U22 IOSTANDARD LVCMOS33 } [get_ports {LED[2]}]
set_property -dict { PACKAGE_PIN U21 IOSTANDARD LVCMOS33 } [get_ports {LED[3]}]
set_property -dict { PACKAGE_PIN V22 IOSTANDARD LVCMOS33 } [get_ports {LED[4]}]
set_property -dict { PACKAGE_PIN W22 IOSTANDARD LVCMOS33 } [get_ports {LED[5]}]
set_property -dict { PACKAGE_PIN U19 IOSTANDARD LVCMOS33 } [get_ports {LED[6]}]
set_property -dict { PACKAGE_PIN U14 IOSTANDARD LVCMOS33 } [get_ports {LED[7]}]

# BTNC reset (bank 34, follows your J18 jumper = 2.5V)
set_property -dict { PACKAGE_PIN P16 IOSTANDARD LVCMOS25 } [get_ports {BTNC}]

# External Pmod OLED on JB (Bank 13, 3.3V)
set_property -dict { PACKAGE_PIN W12 IOSTANDARD LVCMOS33 } [get_ports oled_cs_n]       ;# JB1  -> pin 1 CS
set_property -dict { PACKAGE_PIN W11 IOSTANDARD LVCMOS33 } [get_ports oled_spi_data]   ;# JB2  -> pin 2 SDIN
set_property -dict { PACKAGE_PIN W8  IOSTANDARD LVCMOS33 } [get_ports oled_spi_clk]    ;# JB4  -> pin 4 SCLK
set_property -dict { PACKAGE_PIN V12 IOSTANDARD LVCMOS33 } [get_ports oled_dc_n]       ;# JB7  -> pin 7 D/C
set_property -dict { PACKAGE_PIN W10 IOSTANDARD LVCMOS33 } [get_ports oled_reset_n]    ;# JB8  -> pin 8 RES
set_property -dict { PACKAGE_PIN V9  IOSTANDARD LVCMOS33 } [get_ports oled_vbat]       ;# JB9  -> pin 9 VBATC
set_property -dict { PACKAGE_PIN V8  IOSTANDARD LVCMOS33 } [get_ports oled_vdd]        ;# JB10 -> pin 10 VDDC

set_property -dict { PACKAGE_PIN Y9 IOSTANDARD LVCMOS33 } [get_ports clock_osc]
create_clock -period 10.000 -name osc_clk [get_ports clock_osc]
set_clock_groups -asynchronous -group [get_clocks osc_clk] -group [get_clocks clk_fpga_0]