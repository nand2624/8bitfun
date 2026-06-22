__sfr __at(0x90) P1;

void delay(void) {
	volatile unsigned long i;
	for(i=0; i<6000000; i++);
	}
	

void main(void) {
	 while(1) {
		P1 = 0xFD;
		delay();
		P1 = 0xFF;
		delay();
	}
}
