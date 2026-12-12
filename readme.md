# Sipeed Tang Nano 9K — Hardware Reference

## 1. Board Identification

+-----------------------+---------------------------+
|       Property        |       Specification       |
+-----------------------+---------------------------+
| Board                 | Sipeed Tang Nano 9K       |
| Board revision        | 3674                      |
| FPGA manufacturer     | Gowin Semiconductor       |
| FPGA family           | LittleBee                 |
| FPGA model            | GW1NR-LV9                 |
| Full FPGA part number | GW1NR-LV9QN88PC6/I5       |
| Package               | QN88P                     |  
| Speed grade           | C6                        |
| Temperature grade     | Industrial (I5)           |
| FPGA marking          | `2604C PEAN69.00`         |
| Main clock            | 27 MHz crystal oscillator |
| Onboard debugger      | Bouffalo Lab BL702        |
| USB connection        | USB Type-C                |
+-----------------------+---------------------------+
**Note:** `2604C` is the FPGA's silicon marking, not the PCB revision. The board revision is 3674.

## 2. FPGA Logic Resources

+------------------------+-------------+
|       Resource         |   Capacity  |
+------------------------+-------------+
| LUT4 logic units       | 8,640       |
| Flip-flops (FF)        | 6,480       |
| Shadow SRAM (SSRAM)    | 17,280 bits |
| Block SRAM (BSRAM)     | 468 Kbits   |
| Number of BSRAM blocks | 26          |
| Embedded User Flash    | 608 Kbits   |
| DSP 18 × 18 multipliers| 20          |
| PLLs                   | 2           |
+------------------------+-------------+

### Memory

+------------------------+-------------+---------------+
|        Memory          |  Capacity   | Approx. bytes |
+------------------------+-------------+---------------+
| Embedded BSRAM         | 468 Kbits   | 58.5 KB       |
| Shadow SRAM            | 17,280 bits | 2.1 KB        |
| Embedded User Flash    | 608 Kbits   | 76 KB         |
| External SPI NOR Flash | 32 Mbits    | 4 MB          |
| External PSRAM         | 64 Mbits    | 8 MB          |
+------------------------+-------------+---------------+
**Important:** The embedded User Flash and external SPI Flash are separate resources. The external SPI Flash can also be used for application data and other persistent storage.

## 3. Onboard Peripherals and Interfaces

+-----------------------+--------------------------------------+
|      Component        |            Description               |
+-----------------------+--------------------------------------+
| USB debugger          | BL702 provides USB-JTAG and USB-UART |
| HDMI connector        | Digital video output                 |
| RGB display interface | Parallel RGB display connection      |
| SPI display interface | Connector for SPI display            |
| TF card slot          | MicroSD/TF card interface            |
| GPIO headers          | 2 × 24-pin, 2.54 mm pitch            |
| User buttons          | 2 programmable buttons               |
| User LEDs             | 6 programmable LEDs                  |
| Clock source          | 27 MHz oscillator                    |
+-----------------------+--------------------------------------+
The FPGA has configurable I/O drive strengths (including 4, 8, 16 and 24 mA), pull-up/pull-down options, bus keepers and open-drain output support.

## 4. Onboard BL702 Debugger

The BL702 microcontroller provides the interface between the computer and the FPGA.

- USB-JTAG: FPGA programming and debugging.
- USB-UART: Serial communication with the FPGA design.
- No external USB-Blaster is normally required.

## 5. FPGA Capabilities

The board does not contain a hard-core application CPU.

However, FPGA logic can implement:

- Custom digital logic and state machines.
- ALUs and arithmetic circuits.
- UART, SPI and I²C controllers.
- Memory controllers.
- Video timing and display controllers.
- Soft-core processors, including RISC-V implementations.
- Hardware accelerators and parallel processing circuits.

A soft-core processor uses FPGA logic resources rather than a dedicated hard CPU.

## 6. Development Tools

+-----------------------------+--------------------------------------------------------+
|           Tool              |                      Purpose                           |
+-----------------------------+--------------------------------------------------------+
| Gowin EDA Education Edition | Vendor synthesis, implementation and programming tools |
| Yosys                       | Open-source RTL synthesis                              |
| nextpnr-himbaechel          | Place and route                                        |
| Apicula                     | Gowin bitstream generation                             |
| openFPGALoader              | FPGA programming                                       |
| Icarus Verilog              | Verilog simulation                                     |
| GTKWave                     | Simulation waveform inspection                         |
+-----------------------------+--------------------------------------------------------+
**Open-source toolchain:** Yosys → nextpnr-himbaechel → Apicula → openFPGALoader.

Tool versions must be compatible with one another and with the GW1NR-9 device.

## 7. Electrical and Hardware Notes

- Check the FPGA pin map and schematic before connecting external circuits.
- GPIO voltage limits depend on the relevant FPGA I/O bank and its supply voltage.
- Do not assume every GPIO is 3.3 V tolerant.
- Never connect 5 V logic directly without suitable level shifting.
- Check pin assignments before writing board-specific constraints.
- The onboard 27 MHz oscillator is the primary clock source; use PLLs when another clock frequency is required.
- HDMI output is a digital video interface; do not assume the board implements every feature of the HDMI standard.

## 8. Useful References

- [Sipeed Tang Nano 9K Official Wiki](https://wiki.sipeed.com/hardware/en/tang/Tang-Nano-9K/Nano-9K.html)
- [Official Tang Nano 9K Datasheet](https://dl.sipeed.com/fileList/TANG/Nano%209K/1_Specification/Sipeed_Tang_nano_9K_Datasheet_ENV1.0.pdf)
- [Sipeed Hardware Files and Schematics](https://dl.sipeed.com/shareURL/TANG/Nano%209K)
- [Gowin EDA](https://www.gowinsemi.com/en/support/download_eda/)
- [Yosys](https://github.com/YosysHQ/yosys)
- [nextpnr](https://github.com/YosysHQ/nextpnr)
- [Apicula](https://github.com/YosysHQ/apicula)
- [openFPGALoader](https://github.com/trabucayre/openFPGALoader)
- [oss-cad-suite](https://github.com/YosysHQ/oss-cad-suite-build)

---
**My board:** Tang Nano 9K, PCB revision 3674, FPGA GW1NR-LV9QN88PC6/I5.

# Basics of FPGA programming

- This includes mainly 4 steps
    1. Synthesis       => Specifies which gates are needed
    2. Place and Route => Decides which cells of the FPGA will become the gates and how the wires will run between them
    3. Pack            => Converts the layout into one file to be loaded into the FPGA chip
    4. Load            => Sends the packed file into the FPGA chip

    +-------------+      +-----------------+      +------------+      +----------------+
    |    yosys    |  ->  |     nextpnr     |  ->  | gowin_pack |  ->  | openFPGALoader |
    | (Synthesis) |      | (Place & route) |      |   (Pack)   |      |     (Load)     |
    +-------------+      +-----------------+      +------------+      +----------------+