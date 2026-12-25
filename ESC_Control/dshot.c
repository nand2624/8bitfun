#include "../src/nop_delays.h"
#include "../src/register.h"

// macro for loop unroll
//bi-directional dshot (if not flip the logic)

#define SEND_BIT(frame, bit_mask) \
  {                               \
    if (frame & bit_mask)         \
    {                             \
      RX_PIN = 0;                 \
      NOP_DS_HIGH_1();            \
      RX_PIN = 1;                 \
      NOP_DS_LOW_1();             \
    }                             \
    else                          \
    {                             \
      RX_PIN = 0;                 \
      NOP_DS_HIGH_0();            \
      RX_PIN = 1;                 \
      NOP_DS_LOW_0();             \
    }                             \
  }

  //bi-directional dshot (if not remove inversion in CRC frame)
uint16_t crc_calc(uint16_t throttle, uint8_t request_telemetry)
{
  uint16_t frame = (throttle << 1) | (request_telemetry ? 1 : 0); // append telemetry bit
  // CRC calculation
  uint16_t crc = (~(frame ^ (frame >> 4) ^ (frame >> 8))) & 0x0F; // shift the frame right by 4 and 8 and XOR to get checksum. then mask the garbage bits preserving the 4 bit crc lsb
  // shift frame left by 4 bits and append CRC
  return (frame << 4) | crc;
}

uint16_t crc_decode(uint16_t tel_frame)
{
  tel_frame << 3;
  uint8_t crc_value = tel_frame & 0b0000000000001111;
  return crc_value;
}


void send_dshot_frame(uint16_t frame)
{
  EA = 0; // disable global interrupt
  SEND_BIT(frame, 0x8000);
  SEND_BIT(frame, 0x4000);
  SEND_BIT(frame, 0x2000);
  SEND_BIT(frame, 0x1000);
  SEND_BIT(frame, 0x0800);
  SEND_BIT(frame, 0x0400);
  SEND_BIT(frame, 0x0200);
  SEND_BIT(frame, 0x0100);
  SEND_BIT(frame, 0x0080);
  SEND_BIT(frame, 0x0040);
  SEND_BIT(frame, 0x0020);
  SEND_BIT(frame, 0x0010);
  SEND_BIT(frame, 0x0008);
  SEND_BIT(frame, 0x0004);
  SEND_BIT(frame, 0x0002);
  SEND_BIT(frame, 0x0001);
 
  #if USE_TELEMETRY == 0
    EA = 1;
  #endif
}

uint16_t dshot_tel_frame(void) // also enable bank switching
{
  // assumes global interrupts are disabled
  uint8_t timestamp_old;
  uint8_t timestamp_new;
  uint8_t delta_time;

  uint8_t bit_count = 0;
  uint16_t working_buffer = 0;
  uint8_t timeout = 255;

  while (P3_1 != 0) //exit loop if line doesn't go low 
  {
    timeout--;
    if (timeout == 0)
    {
      return 0; // timeout occurred
    }
  }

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
  // tel_frame_ready = 1;
  EA = 1; // enable global interrupts
  return working_buffer;
}

uint8_t dshot_arm_nonblocking(void)
{
  static uint16_t ticks = 0; // declare static ticks for tracking
  uint8_t time_now = 0;
  static uint8_t past_time = 0;

  time_now = millis_tick - past_time;
  if (time_now >= 5)
  {
    past_time = millis_tick;
    ticks++;
    if (ticks >= 65)
    {
      return 1;
    }
    else
    {
      uint16_t frame = crc_calc(0, 0); // send 0 for arming
      send_dshot_frame(frame);
    }
  }
  return 0;
}
