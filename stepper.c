#include <stdio.h>
#include <string.h>
#include "register.h"

volatile unsigned char delay = 0;						  // delay flag
unsigned char set_delay = 1;							  // loop the timer n times for delay; 50 = 500ms delay
__code unsigned char steps[4] = {0xA0, 0x60, 0x50, 0x90}; // gpio state array for stepper

void timer0_isr(void) __interrupt(1)
{
	TH0 = 0xE8; //set 0x15 for 60000 count
	TL0 = 0x90; //set 0xA0 for 60000 count
	static unsigned char count = 0;
	count++;
	if (count == set_delay)
	{
		count = 0;
		delay = 1;
	}
}

void main(void)
{
	P1_MOD_OC  &= 0x0F;
	TMOD = bT0_M0;
	T2MOD = bTMR_CLK | bT0_CLK; // set fast mode
	TCON = TR0;
	IE = EA | ET0;
	unsigned char current_step = 0;

	while (1)
	{

		if (delay == 1)
		{

			P1 = (P1 & 0x0F) | steps[current_step]; // mask the low byte and write the step to high byte
			current_step = (current_step + 1) % 4;	// returns the reminder. At fouth step, it loops back to 0
			delay = 0;
			P1 ^= 0x02; // change the led status on P1.1
		}
	}
}
