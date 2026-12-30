#ifndef NOP_DELAY_H
#define NOP_DELAY_H

#define NOP() __asm nop __endasm
#define NOP5() \
  NOP();       \
  NOP();       \
  NOP();       \
  NOP();       \
  NOP()
#define NOP10() \
  NOP5();       \
  NOP5();

// dshot frequency is 300khz and system frequency is 23.1Mhz
// Logic pulse width
#define NOP_DS_HIGH_0() \
  NOP10();              \
  NOP10();              \
  NOP5();               \
  NOP();                \
  NOP(); // 27nop's (at 23.1Mhz 27C = 1.17us -> 1C_H + 27C_NOP + 1C_L = 29C or 1.25uS)
#define NOP_DS_HIGH_1() \
  NOP10();              \
  NOP10();              \
  NOP10();              \
  NOP10();              \
  NOP10();              \
  NOP5();               \
  NOP(); // 56 nop's (58 total cycles for 2.5uS including transition at 23.1Mhz)
//~ 1.25uS
#define I2C_delay() \
  NOP10();          \
  NOP10();          \
  NOP5();           \
  NOP();            \
  NOP();

#define NOP50() \
  NOP10();      \
  NOP10();      \
  NOP10();      \
  NOP10();      \
  NOP10();

// Start here to account for ~5-8 cycles of if/OR overhead per bit:
#define NOP_TEL_BIT() \
  NOP10();            \
  NOP10();            \
  NOP10();            \
  NOP10();            \
  NOP5();             \
  NOP();              \
  NOP();              \
  NOP();

#define NOP_TEL_HALF() \
  NOP10();             \
  NOP();               \
  NOP();               \
  NOP();               \
  NOP();

#define WAIT_17us() \
  NOP50();          \
  NOP50();          \
  NOP50();          \
  NOP50();          \
  NOP50();          \
  NOP50();          \
  NOP50();          \
  NOP50();

#define WAIT_25us() \
  NOP50();          \
  NOP50();          \
  NOP50();          \
  NOP50();          \
  NOP50();          \
  NOP50();          \
  NOP50();          \
  NOP50();          \
  NOP50();          \
  NOP50();          \
  NOP50();          \
  NOP50();

// Trailing pulse width
// #define NOP_DS_LOW_0() NOP10();NOP10();NOP10();NOP10();NOP5();NOP();NOP();NOP(); //48 cycles make up 2.08us of low trailing width at 23.1Mhz
// #define NOP_DS_LOW_1() NOP10();NOP5();NOP();NOP();NOP();NOP(); //19 cycles make up for 0.83us of low trailing width at 23.1Mhz (todo: reduce cycles and account for comparision cycles)

// Trailing pulse width
#define NOP_DS_LOW_0() \
  NOP10();             \
  NOP10();             \
  NOP10();             \
  NOP5();              \
  NOP(); // padding cycles for lower width
#define NOP_DS_LOW_1() \
  NOP();               \
  NOP(); // padding cycles for lower width

#endif
