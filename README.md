# UART-to-SPI-OLED-Bridge-with-an-Asynchronous-FIFO-on-Zynq-7000-ZedBoard-
## Type on a PC terminal and watch the characters appear on an OLED. A bare-metal ARM application forwards each keystroke into the FPGA fabric, where a hand-written Verilog UART receiver decodes it, a Gray-pointer asynchronous FIFO carries it across two unrelated clock domains, and an SSD1306 SPI controller draws it on the display.

The ZedBoard's USB-UART port is wired only to the processing system (PS), so the FPGA fabric (PL) cannot see keystrokes directly. This project bridges that gap and then does the interesting part in hardware:

The terminal sends text over the board's USB-UART to PS UART1.
A bare-metal ARM application forwards each byte out of PS UART0, which is routed into the fabric through EMIO.
A custom UART receiver in the PL decodes the serial stream (115200 baud, 8N1).
Printable characters are written into a 64 x 8 asynchronous FIFO that spans the UART (write) and OLED (read) clock domains.
An OLED controller reads the FIFO, expands each ASCII character into an 8-column glyph, and sends it over SPI (10 MHz, mode 3) to a 128x32 SSD1306 OLED.

## Key properties:
i)Two real clock domains. The write side runs on the PS clock (FCLK_CLK0) and the read side on the board's own 100 MHz oscillator. Both are nominally 100 MHz but come from different sources, so the crossing is genuine. 

ii)Gray-coded pointers, 2-FF synchronizers. Only the pointers cross the boundary, and a sampled pointer is always the old or the new value.

iii)Conservative flags. full and empty may lag the true state by a couple of cycles but never allow an overflow or underflow.

iv)Handshaked display writes. The OLED controller holds sendDataValid until sendDone acknowledges, so one character always finishes before the next.


## References
C. E. Cummings, "Clock Domain Crossing (CDC) Design & Verification Techniques Using SystemVerilog," SNUG Boston 2008.

C. E. Cummings, "Simulation and Synthesis Techniques for Asynchronous FIFO Design," SNUG San Jose 2002.
