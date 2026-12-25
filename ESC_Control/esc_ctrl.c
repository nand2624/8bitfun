#include <stdint.h>
#include "esc_ctrl.h"
#include "../src/register.h"

__sbit __at(0x94) PIN; // 0x94 is P1.4

void rx_tel_isr(void) __interrupt(0) __using(1) // also enable bank switching
{
  uint8_t timestamp_old;
  uint8_t timestamp_new;
  uint8_t delta_time;

  uint8_t bit_count = 0;
  uint16_t working_buffer = 0;

  while (bit_count < 16)
  {
    timestamp_old = TL0; // record timestamp
    while ((P3_1) == 0)  // wait till the line is released
    {
    }

    timestamp_new = TL0;                        // record current timestamp
    delta_time = timestamp_new - timestamp_old; // calculate delta

    working_buffer <<= 1; // shift bit to right
    if (delta_time >= DS_HIGH)
    {
      working_buffer |= 0x01; // assign bit 1
    }
    bit_count++;
    if (bit_count < 16) // if 15 bits are recorded, frame is complete thus release.
    {
      while ((P3_1) != 0) // if not, wait again till the line triggers
      {
      }
    }
  }
  // Frame is complete. copy the result to main buffer, set flag and exit the ISR
  tel_buffer = working_buffer;
  tel_frame_ready = 1;
}

