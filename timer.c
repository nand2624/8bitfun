#include <stdbool.h>

__sfr __at(0x90) P1;
__sfr __at(0x8C) TH0;
__sfr __at(0x8A) TL0;
__sfr __at(0x89) TMOD;
__sfr __at(0x88) TCON;
__sfr __at(0xC9) T2MOD;

unsigned char set_count = 50;

void delay(void)
{
	unsigned char count = 0;
	while (count < set_count)
	{

		if (TCON & 0x20)
		{
			count++;
			TCON &= ~0x20;
			TH0 = 0x15;
			TL0 = 0xA0;
		}
	}
}

void main(void)
{
    T2MOD = 0x90;
    TMOD = 0x01;
    TCON = 0x10;
    

    while (1)
    {
        P1 = 0xFD;
        delay();
        P1 = 0xFF;
        delay();
    }
}
