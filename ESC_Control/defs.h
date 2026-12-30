#ifndef DEFS_H
#define DEFS_H

#include <stdint.h>
#include "../src/register.h"
#include "../src/nop_delays.h"

#define USE_TELEMETRY 1 // Use telemetry flag for compiler

#define TL_BIT 0
#define DS_LOW 29  // 1.25uS at 23.1Mhz
#define DS_HIGH 58 // 2.5uS at 23.1Mhz

#define MOTOR_POLE_PAIRS 2

// timer
#define T2_Value 63610 // timer 2 reload value for 1000hz

#define TEL_BIT_TICKS 62 /*64 2.67 us at 24 MHz for DShot300 telemetry */
#define TEL_HALF_TICKS (TEL_BIT_TICKS >> 1)

#endif
