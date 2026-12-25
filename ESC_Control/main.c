#include <stdio.h>
#include "esc_ctrl.h"
#include "timer.c"
#include "esc_ctrl.c"
#include "dshot.c"

void main(void)
{
    // (set the clock here first, see below)
    SAFE_MODE = 0x55; // Enter SAFE_MODE step1
    SAFE_MODE = 0xAA; // step2

    CLOCK_CFG &= ~0x07; // Clear last 3 bits
    CLOCK_CFG |= F_24M; // Write new value to aim for 24Mhz (you don't get exact 24Mhz using RC osc unless enabling usb stack which seems to synchronize the clock)
    SAFE_MODE = 0XAA;   // terminate safe mode by writing any value */

    // set quasi mode using SFR (default)
    P1_MOD_OC = 0xFF;
    P1_DIR_PU = 0xFF;

    timer0_Init();
    timer2_Init();

    IE |= ET0 | ET2; // enable Timer2 interrupt
    EA = 1;          // enable global interrupt

    uint8_t is_armed = 0;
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
           uint16_t tel_frame = dshot_tel_frame();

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
