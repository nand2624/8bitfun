#include <stdio.h>
#include <string.h>
#include "register.h"
#define array_size 8

volatile unsigned char delay = 0;	// delay flag
unsigned char set_delay = 50;		// loop the timer n times for delay; 50 = 500ms delay
volatile unsigned char uart_rx = 0; // uart rx flag
volatile unsigned char uart_tx = 0; // uart tx flag
volatile unsigned char received_text[array_size];
volatile unsigned char received_length;

void uart0_isr(void) __interrupt(4)
{
	static unsigned char byte = 0; // define isr variable for array index

	if (SCON & 0x02)			   // check and clear transmit interrupt flag
	{
		SCON &= ~0x02;
		uart_tx = 1;
	}

	if (SCON & 0x01) // check and clear receive interrupt flag
	{
		// received_text[byte] = SBUF; // copy received byte from buffer to array based on index
		SCON &= ~0x01; // clear interrupt flag
		unsigned char c = SBUF;
		if (c == '\n')
		{
			uart_rx = 1; // uart array ready
			received_length = byte; //copy the index as length
			byte = 0; // reset index
		}

		else if (byte < array_size - 1)
		{
			received_text[byte] = c; //append the received byte to buffer array wrt to index
			byte++; // increment index;
		}
	}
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
	PCON |= SMOD;						  // set UART Timer mode
	TH1 = 0xD9;							  // set initial timer value
	TMOD = bT1_M1 | bT0_M0;				  // set auto reload mode
	TCON = TR1 | TR0;					  // Initialize timer 0 and timer 1
	IE = EA | ES | ET0;					  // Enable global, uart interrupt and timer0 interrput
	SCON = SM1 | REN;					  // configure uart registers

	while (1)
	{

		if (uart_rx) // if uart_rx flag is set
		{
			for (volatile unsigned char i = 0; i < received_length; i++)
			{
				SBUF = received_text[i]; // load received text back to buffer for transmission
				while (uart_tx != 1)	 // wait till the tx is complete and transmit isr is set
					;
				uart_tx = 0;
			}
			uart_rx = 0;
		}
	}
}
