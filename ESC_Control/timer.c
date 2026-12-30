#include "../src/register.h"
#include "defs.h"

volatile uint8_t timer2_flag = 0;
volatile uint8_t millis_tick = 0;

void timer2_Init(void)
{
  T2CON &= ~(RCLK | TCLK); // clear bits to select non-serial port baud rate generator mode.
  T2CON &= ~(C_T2);        // clear to select internal clock
  T2MOD &= ~(bT2_CLK);     // Timer2 clock is Fsys/12
  T2CON &= ~(CP_RL2);      // clear to select 16-bit reload timer/counter function of Timer2.
  RCAP2 = T2_Value;        // (reload value) 23.1Mhz/12 = 1.925Mhz, For 200HZ (1.925Mhz/200)=9625 and 65535-9625 = 55910
  T2COUNT = T2_Value;      // Initialize with same value as reload value
  T2CON |= TR2;            // Initialize timer2
}

void timer2_isr(void) __interrupt(5)
{
  T2CON &= ~TF2_CAP1F;
  // timer2_flag = 1; // set cpu flag
  P1 ^= 0x02;
  millis_tick++;
  // send_frame(current_frame);
}

void timer0_Init(void) // timer0 with auto-reload
{
  TMOD |= bT0_M1;              // set 8-bit auto-reload.
  TH0 = 0x00;                  // reload value set to 0
  T2MOD |= bTMR_CLK | bT0_CLK; // set timer clock to Fsys
  TCON |= TR0;                 // enable Timer 0
}
