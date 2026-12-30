#include "../src/nop_delays.h"
#include "../src/register.h"
#include "pins.h"

volatile uint16_t frame; // send a non-zero to initialize with unarmed state

// macro for loop unroll
// bi-directional dshot (if not flip the logic)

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

#define SAMPLE_BIT(byte_var, mask) \
  {                                \
    if (RX_PIN)                    \
    {                              \
      byte_var |= (mask);          \
    }                              \
    NOP_TEL_BIT();                 \
  }

// Standard 5-bit GCR to 4-bit nibble lookup table (0xFF = invalid symbol)
static const uint8_t gcr_decode_table[32] = {
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0x09, 0x0A, 0x0B, 0xFF, 0x0D, 0x0E, 0x0F,
    0xFF, 0xFF, 0x02, 0x03, 0xFF, 0x05, 0x06, 0x07,
    0xFF, 0x00, 0x08, 0x01, 0xFF, 0x04, 0x0C, 0xFF};

uint16_t dshot_tel_decode_erpm(uint32_t gcr20, uint32_t *erpm_out)
{
  uint16_t decoded = 0;
  uint8_t i;

  // Decode four 5-bit GCR symbols into four 4-bit nibbles (MSB first)
  for (i = 0; i < 4; i++)
  {
    uint8_t sym = (uint8_t)((gcr20 >> (15 - (i * 5))) & 0x1F);
    uint8_t nibble = gcr_decode_table[sym];
    if (nibble == 0xFF)
    {
      return 0xE0 | i; // Invalid GCR symbol (bad read / noise)
    }
    decoded = (decoded << 4) | nibble;
  }

  // Verify 4-bit inverted CRC: ~(d ^ (d >> 4) ^ (d >> 8)) & 0x0F
  uint16_t payload = decoded >> 4; // 12 bits: eeemmmmmmmmm
  uint8_t crc = decoded & 0x0F;
  uint8_t calc_crc = (~(payload ^ (payload >> 4) ^ (payload >> 8))) & 0x0F;

  if (crc != calc_crc)
  {
    return 0xE4; // CRC mismatch
  }

  // Motor stopped (idle) reports 0x0FFF
  if (payload == 0x0FFF)
  {
    *erpm_out = 0;
    return 1;
  }

  // Unpack period in microseconds: mantissa << exponent
  uint16_t period_us = (payload & 0x01FF) << ((payload >> 9) & 0x07);
  if (period_us == 0)
  {
    *erpm_out = 0;
    return 0;
  }

  // eRPM (in hundreds of eRPM, or multiply by 100 for raw eRPM)
  // eRPM = 60,000,000 / period_us
  *erpm_out = (60000000UL / period_us); // returns eRPM / 100
  return 1;
}

// bi-directional dshot (if not remove inversion in CRC frame)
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
  EA = 1;
}

uint32_t dshot_tel_read_raw21(void)
{
  uint8_t timeout = 255;
  uint8_t b2 = 0, b1 = 0, b0 = 0;

  EA = 0;
  WAIT_17us(); // known minimum delay

  // 1. Wait for falling edge
  while (RX_PIN && --timeout)
    ;

  if (timeout == 0)
  {
    EA = 1;
    return 0;
  }

  // 2. Align to center of bit 0 (~1.33 us after falling edge)
  NOP_TEL_HALF();

  // 3. Unrolled 21-bit capture (constant execution time per bit)
  // Top 5 bits (bits 20..16) -> b2
  SAMPLE_BIT(b2, 0x10);
  SAMPLE_BIT(b2, 0x08);
  SAMPLE_BIT(b2, 0x04);
  SAMPLE_BIT(b2, 0x02);
  SAMPLE_BIT(b2, 0x01);

  // Middle 8 bits (bits 15..8) -> b1
  SAMPLE_BIT(b1, 0x80);
  SAMPLE_BIT(b1, 0x40);
  SAMPLE_BIT(b1, 0x20);
  SAMPLE_BIT(b1, 0x10);
  SAMPLE_BIT(b1, 0x08);
  SAMPLE_BIT(b1, 0x04);
  SAMPLE_BIT(b1, 0x02);
  SAMPLE_BIT(b1, 0x01);

  // Bottom 8 bits (bits 7..0) -> b0
  SAMPLE_BIT(b0, 0x80);
  SAMPLE_BIT(b0, 0x40);
  SAMPLE_BIT(b0, 0x20);
  SAMPLE_BIT(b0, 0x10);
  SAMPLE_BIT(b0, 0x08);
  SAMPLE_BIT(b0, 0x04);
  SAMPLE_BIT(b0, 0x02);
  SAMPLE_BIT(b0, 0x01);

  EA = 1;

  // Combine into 32-bit raw value (do XOR after returning if testing raw first)
  return ((uint32_t)b2 << 16) | ((uint32_t)b1 << 8) | b0;
}

uint8_t dshot_arm_nonblocking(void)
{
  static uint8_t ticks = 0; // declare static ticks for tracking
  uint8_t time_now = 0;
  static uint8_t past_time = 0;

  time_now = millis_tick - past_time;
  uint16_t frame = crc_calc(0, 0); // send 0 for arming

  if (time_now >= 5) // 5 ticks = 5 ms; frame frequency is around 200Hz
  {
    past_time = millis_tick;
    ticks++;

    if (ticks >= 200) // should be more than 300ms..200*5 is around 1s
    {
      return 1;
    }
    else
    {
      send_dshot_frame(frame);
    }
  }
  return 0;
}
