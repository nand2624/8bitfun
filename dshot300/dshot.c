#include <stdint.h>
#include "../src/register.h"
#include "../src/nop_delays.h"

__sbit __at(0x94) PIN; // Note: 0x90 is actually P1.0. For P1.1, use 0x91.

#define TL_BIT 0x0

// fysys is 23.1Mhz
// #define T2_Value 55910 //for 200hz
#define T2_Value 63610 // for 1000hz

#define SEND_BIT(frame, bit_mask) \
  {                               \
    if (frame & bit_mask)         \
    {                             \
      PIN = 1;                    \
      NOP_DS_HIGH_1();            \
      PIN = 0;                    \
      NOP_DS_LOW_1();             \
    }                             \
    else                          \
    {                             \
      PIN = 1;                    \
      NOP_DS_HIGH_0();            \
      PIN = 0;                    \
      NOP_DS_LOW_0();             \
    }                             \
  }

volatile uint16_t frame = 0; // send a non-zero to initialize with unarmed state
volatile uint8_t timer2_flag = 0;
volatile uint8_t millis_tick = 0;

uint16_t crc_calc(uint16_t throttle, uint8_t request_telemetry)
{
  uint16_t frame = (throttle << 1) | (request_telemetry ? 1 : 0); // append telemetry bit
  // CRC calculation
  uint16_t crc = (frame ^ (frame >> 4) ^ (frame >> 8)) & 0x0F; // shift the frame right by 4 and 8 and XOR to get checksum. then mask the garbage bits preserving the 4 bit crc lsb
  // shift frame left by 4 bits and append CRC
  return (frame << 4) | crc;
}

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
  EA = 1; // enable global interrupt (enable here if not using bi-dir)
}
// To-do
// set up timer0/1
// set up interrupt to trigger on edges
// measure and store delay between each edge-edge trigger
// decode the stored delays

// Returns 1 when armed, returns 0 if still arming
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

void timer2_isr(void) __interrupt(5)
{
  T2CON &= ~TF2_CAP1F;
  // timer2_flag = 1; // set cpu flag
  //P1 ^= 0x02;
  millis_tick++;
  // send_frame(current_frame);
}

void main(void)
{
  // (set the clock here first, see below)
  SAFE_MODE = 0x55; // Enter SAFE_MODE step1
  SAFE_MODE = 0xAA; // step2

  CLOCK_CFG &= ~0x07; // Clear last 3 bits
  CLOCK_CFG |= F_24M; // Write new value to aim for 24Mhz (you don't get exact 24Mhz using RC osc unless enabling usb stack which seems to synchronize the clock)
  SAFE_MODE = 0XAA;   // terminate safe mode by writing any value */

  // set quasi mode using SFR
  P1_MOD_OC = 0xFF;
  P1_DIR_PU = 0xFF;

  timer2_Init(); // Init Timer2
  IE |= ET2;     // enable Timer2 interrupt
  EA = 1;        // enable global interrupt

  uint8_t is_armed = 0;
  // throttle = 1048;
  // P1 ^= 0x02;

  uint16_t throttle = 0;
  uint16_t last_throttle = 0;

  uint8_t millis_now = 0;
  uint8_t millis_dshot_last = 0;
  uint8_t millis_throttle_last = 0;

  // arm once after boot
  while (!is_armed) // send 0 for 300ms
  {
    is_armed = dshot_arm_nonblocking();
  }

  while (1)
  {
    // P1 ^= 0x02;
    millis_now = millis_tick - millis_dshot_last;

    if (is_armed && millis_now >= 5) // update every 5ms (200hz)
    {
      millis_dshot_last = millis_tick;

      if (throttle != last_throttle)
      {
        // P1 ^= 0x02;
        frame = crc_calc(throttle, TL_BIT); // calculate CRC and append to new frame
        last_throttle = throttle;
      }
      send_dshot_frame(frame); // send the new frame with CRC

      WAIT_30us();
    }

    millis_now = millis_tick - millis_throttle_last;

    if (millis_now >= 10) // update every 10ms
    {
      millis_throttle_last = millis_tick;
      throttle++;
      if (throttle == 2048)
      {
        throttle = 48; // reset
      }
    }
  }
}
