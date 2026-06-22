#include <stdint.h>

__sfr __at(0xFC) SPI0_SETUP;
//__sfr __at(0xFB) SPI0_S_PRE
__sfr __at(0xFB) SPI0_CK_SE;
__sfr __at(0xFA) SPI0_CTRL;
__sfr __at(0xF9) SPI0_DATA;
__sfr __at(0xF8) SPI0_STAT;
__sfr __at(0x90) P1;
__sfr __at(0xA8) IE;		// interrupt register
__sfr __at(0xE8) IE_EX;		// extended interrupt
__sfr __at(0x92) P1_MOD_OC; // P1 port output mode register
__sfr __at(0x93) P1_DIR_PU; // P1 port direction control and pull-up enable register

#define S0_MOSI_OE 0x40 // 1 SPI0 MOSI output enabled.
#define S0_SCK_OE 0x20	// 1: SPI0 SCK output enabled
#define S0_CLR_ALL 0x02 // 1: Empty SPI0 interrupt flag and FIFO.

#define S0_IE_FIFO_OV 0x40 //
#define S0_IE_BYTE 0x10	   // Data byte transfer completed interrupt enable bit
#define S0_IF_BYTE 0x10	   // Data byte transmit done interrupt flag bit 1: One byte transmission is done.
#define S0_T_FIFO 0x04	   // SPI0 transmit FIFO count. 0 and 1 both are valid.
#define S0_FREE 0x08
#define S0_AUTO_IF 0x01 // Byte receive done interrupt flag auto reset enable bit through FIFO effective operation

#define IE_SPI0 0x01 // SPI0 interrupt enable bit
#define EA 0x80		 // Global interrupt enable

#define CS 0x40	  // CS pin (gpio 1.6)
#define LED 0x02  // led pin (gpio 1.1)
#define MOSI 0x20 // MOSI pin (gpio 1.5)
#define SCK 0x80  // SCK pin (gpio 1.7)

// volatile uint8_t spi_ok = 0;
/*In SPI master mode, SCK pin output serial clock, and Chip Select output pin can be specified as any I/O
pin.
SPI0 configuration procedure:
(1) Set the SPI clock setting register (SPI0_CK_SE), to configure SPI clock frequency.
(2). Set the bS0_MODE_SLV bit in SPI setup register (SPI0_SETUP) to 0, to select Master mode.
(3). Set the bS0_MST_CLK bit in the SPI control register (SPI0_CTRL), to select mode0 or mode3 as
required.
(4). Set the bS0_SCK_OE and bS0_MOSI_OE bits in SPI control register SPI0_CTRL to 1, and set the
bS0_MISO_OE bit to 0, to set the P1 port direction bSCK and bMOSI to output, bMISO to input, and
chip select pin to outp
*/
void spi_setup(void)
{
	SPI0_CTRL = S0_CLR_ALL;				// reset FIFO
	SPI0_CTRL = S0_SCK_OE | S0_MOSI_OE; // Set SCK and MOSI bit
	P1_MOD_OC &= ~(CS | MOSI | SCK);	// unset (for push-pull)
	P1_DIR_PU |= CS | MOSI | SCK; //set (for push-pull)
	P1 &= ~CS; // toggle CS low

	SPI0_CK_SE = 0x06; // divide by 6 for 1 MHz (sys_clock/spi0_ck_se)
}
void spi_interrupt_setup(void)
{
	SPI0_SETUP |= S0_IE_FIFO_OV | S0_IE_BYTE; // enable fifo overflow interrupt and byte transfer interrupt
	SPI0_CTRL |= S0_AUTO_IF;
	SPI0_STAT |= 0xff; // set 1 to reset
	IE_EX |= IE_SPI0;  // enable spi0 interrupt from extended interrupt register
	IE |= EA;		   // enable global interrupts
}

/* void spi_isr(void) __interrupt(6)
{
	SPI0_STAT |= S0_IF_BYTE; // manually clear the flag
	P1 ^= LED;
	spi_ok = 1;
} */

void spi_transfer(uint16_t data)
{
	uint8_t high_byte = (data >> 8) & 0xFF; // shift 8 bits right
	uint8_t low_byte = data & 0xFF;
	P1 &= ~CS;			   // toggle chip select low
	SPI0_DATA = high_byte; // copy high byte into fifo

	while ((SPI0_STAT & S0_FREE) == 0)
		;

	SPI0_DATA = low_byte; // copy low byte into fifo
	while ((SPI0_STAT & S0_FREE) == 0)
		;	  // test bit via mask
	P1 |= CS; // toggle chip select low
}

void main(void)
{

	uint16_t my_data1 = 0x70FF;
	//uint16_t my_data2 = 0xF800;
	//uint16_t my_data3 = 0x0000;

	spi_setup();
	spi_interrupt_setup();

	while (1)
	{

		spi_transfer(my_data1);

		for (uint8_t i = 0; i < 255; i++) //delay
		{
			for (uint8_t i = 0; i < 255; i++)
			{
				
			}
		}
	}
}
