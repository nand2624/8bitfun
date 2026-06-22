#include <stdbool.h>

__sfr __at(0x90) P1;
__sfr __at(0x8C) TH0;
__sfr __at(0x8A) TL0;
__sfr __at(0x89) TMOD;
__sfr __at(0x88) TCON;
__sfr __at(0xC9) T2MOD;
__sfr __at(0xA8) IE;

void timer0_isr(void) __interrupt(1)
{
	TH0 = 0x15;
        TL0 = 0xA0;
	static unsigned char count = 0; 
	count++;
	if (count == 50)
	{
	P1 ^= 0x02;
	count = 0;
	}
}

void main(void)
{
    T2MOD = 0x90;
    TMOD = 0x01;
    TCON = 0x10;
    IE =  0x82;
while(1);

 }
