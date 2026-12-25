//This example demonstrates system clock configuration and explores timing for few commands.

#include "register.h"

__sbit __at(0x94) PIN;          // Note: 0x90 is actually P1.0. For P1.1, use 0x91.

void main(void) {
    // (set the clock here first, see below)
	SAFE_MODE = 0x55; //Enter SAFE_MODE step1
	SAFE_MODE = 0xAA;//step2


	CLOCK_CFG &= ~0x07; //Clear last 3 bits
	CLOCK_CFG |= F_24M;//Write new value
	SAFE_MODE = 0XAA; //terminate safe mode by writing any value
	
	
    //set quasi mode using SFR
    P1_MOD_OC = 0xFF;
    P1_DIR_PU = 0xFF;
    
    while (1) {
        PIN =0;
        __asm
            nop
            nop
            nop
            nop
            nop
            nop
            nop
            nop
            nop
            nop
            nop
            nop
            nop
            nop
        __endasm;   // N nops
        
        PIN =1;
        __asm
            nop
            nop
            nop
            nop
            nop
            nop
            nop
            nop
            nop
            nop
            nop
            nop
            nop
            nop
        __endasm;
		
		}
