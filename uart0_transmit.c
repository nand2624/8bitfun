#include <stdio.h>
#include <string.h>
#include "register.h"

volatile unsigned char delay = 0;	  // delay flag
volatile unsigned char uart_done = 0; // uart done flag
unsigned char set_delay = 100;		  // loop the timer n times for delay; 50 = 500ms delay

void uart0_isr(void) __interrupt(4)
{
	if (SCON & 0x02)
	{
		SCON &= ~0x02;
	}

	if (SCON & 0x01)
	{
		SCON &= ~0x01;
	}

	uart_done = 1;
}

void timer0_isr(void) __interrupt(1)
{
	TH0 = 0x15;
	TL0 = 0xA0;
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

	T2MOD = bTMR_CLK | bT1_CLK | bT0_CLK; // set fast mode
	PCON |= SMOD;				// set UART Timer mode
	TH1 = 0xD9;					// set initial timer value
	TMOD = bT1_M1 | bT0_M0;		// set auto reload mode
	TCON = TR1 | TR0;			// Initialize timer 0 and timer 1
	IE = EA | ES | ET0;			// Enable global, uart interrupt and timer0 interrput
	SCON = SM1 | REN;			// configure uart registers

	unsigned char text[] = " Hello World ";

	while (1)
	{
		if (delay == 1)
		{
			P1 ^= 0x02;
			for (unsigned char i = 0; i < sizeof(text); i++)
			{
				SBUF = text[i];
				while (uart_done != 1)
					;
				uart_done = 0;
			}

			delay = 0;
		}
	}
}
