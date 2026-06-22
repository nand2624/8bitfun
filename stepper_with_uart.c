// CH552 actual limits:
// Flash: 14336 bytes (0x0000-0x37FF)
// Internal RAM: 256 bytes 
// XDATA: 1024 bytes (0x0000-0x03FF)


#include "register.h"
#include <stdio.h>
#include <string.h>
#define array_size 8

volatile unsigned char delay = 0; // delay flag
unsigned char set_delay =
    1; // loop the timer n times for delay; 50 = 500ms delay
__code unsigned char steps[4] = {
    0xA0, 0x60, 0x50,
    0x90}; // gpio state array for stepper (__code; lives in flash)

volatile unsigned char uart_rx = 0;                       // uart rx flag
volatile unsigned char uart_tx = 0;                       // uart tx flag
volatile __xdata unsigned char received_text[array_size]; // uart buffer
volatile __xdata unsigned char received_length;           // uart rx length
volatile unsigned int stepper_delay = 50;
unsigned char current_step = 0;
unsigned char dir = 0; // 1 for CW , 0 for CC

void uart0_isr(void) __interrupt(4) {
  static unsigned char byte = 0; // define isr variable for array index

  if (SCON & 0x02) // check and clear transmit interrupt flag
  {
    SCON &= ~0x02;
    uart_tx = 1;
  }

  if (SCON & 0x01) // check and clear receive interrupt flag
  {
    // received_text[byte] = SBUF; // copy received byte from buffer to array
    // based on index
    SCON &= ~0x01; // clear interrupt flag
    unsigned char c = SBUF;
    if (c == '\n') {
      uart_rx = 1;            // uart array ready
      received_length = byte; // copy the index as length
      byte = 0;               // reset index
    }

    else if (byte < array_size - 1) {
      received_text[byte] =
          c;  // append the received byte to buffer array wrt to index
      byte++; // increment index;
    }
  }
}

void timer0_isr(void) __interrupt(1) {
  TH0 = 0xE8; // start count from 59536, high byte
  TL0 = 0x90; // start count from 59536, low byte
  static unsigned int count = 0;
  count++;
  if (count == stepper_delay) {
    count = 0;
    delay = 1;
  }
}

void main(void) {
  P1_MOD_OC &= 0x0F;                    // set output in push-pull config
  TMOD = bT1_M1 | bT0_M0;               // set auto reload mode
  T2MOD = bTMR_CLK | bT1_CLK | bT0_CLK; // set fast mode
  PCON |= SMOD;
  TH1 = 0xD9;       // set initial timer value
                    // // set UART Timer mode
  TCON = TR1 | TR0; // Initialize timer 0 and timer 1

  IE = EA | ES | ET0; // Enable global, uart interrupt and timer0 interrput
  SCON = SM1 | REN;   // configure uart registers


  unsigned char ack[] = "ok";
  while (1) {

    if (uart_rx) // check if uart_rx flag is set
    {
      unsigned char string;
      unsigned int number = 0;
      unsigned char digit = 0;
      for (volatile unsigned char i = 0; i < received_length; i++) {
        string = received_text[i];
        if (string >= 0x30 && string <= 0x39) // check if its a number
        {
          digit = string - 0x30; // convert ascii to decimal
          number =
              number * 10 +
              digit; // extract value from individual number over iterations
        }

        if (string == ',') {
          stepper_delay = number; // copy the number to stepper delay
          if (received_text[i + 2] ==
              'W') // check for character at 2 index away from ",".
          {
            dir = 1; // if its W, set direction to CW
          } else {
            dir = 0; // else set the direction to CC
          }
          break;
        }
       
        for (volatile unsigned char i = 0; i < sizeof(ack); i++) // send ack
        {
          SBUF = ack[i];
          while (uart_tx != 1)
            ;
          uart_tx = 0;
        }
      }
       uart_rx = 0; // reset uart flag

    }

    if (delay == 1) {

      P1 = (P1 & 0x0F) | steps[current_step]; // mask the low byte and write
                                              // the step to high byte
      if (dir == 0) {
        current_step =
            (current_step + 1) %
            4; // returns the reminder. At fouth step, it loops back to 0
      }
      if (dir == 1) {
        current_step =
            (current_step + 3) %
            4; // returns the reminder. At fouth step, it loops back to 3
      }

      delay = 0;
      P1 ^= 0x02; // change the led status on P1.1
    }
  }
}
