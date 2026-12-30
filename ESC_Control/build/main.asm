;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.5.0 #15242 (Linux)
;--------------------------------------------------------
	.module main
	
	.optsdcc -mmcs51 --model-small
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _crc_calc_PARM_2
	.globl _OLED_FONT
	.globl _main
	.globl _dshot_tel_read_raw21
	.globl _crc_decode
	.globl _strlen
	.globl _sprintf
	.globl _EA
	.globl _P3_7
	.globl _P3_6
	.globl _P3_5
	.globl _P3_4
	.globl _P3_3
	.globl _P3_2
	.globl _P3_1
	.globl _P3_0
	.globl _P1_7
	.globl _P1_6
	.globl _P1_5
	.globl _P1_4
	.globl _P1_3
	.globl _P1_2
	.globl _P1_1
	.globl _P1_0
	.globl _SPI0_STAT
	.globl _SPI0_DATA
	.globl _SPI0_CTRL
	.globl _SPI0_CK_SE
	.globl _SPI0_SETUP
	.globl _UEP4_1_MOD
	.globl _UEP2_3_MOD
	.globl _UEP2_T_LEN
	.globl _UEP2_CTRL
	.globl _UEP2_DMA
	.globl _UEP1_T_LEN
	.globl _UEP1_CTRL
	.globl _UEP1_DMA
	.globl _UEP0_T_LEN
	.globl _UEP0_CTRL
	.globl _UEP0_DMA
	.globl _USB_INT_ST
	.globl _USB_INT_FG
	.globl _USB_CTRL
	.globl _USB_INT_EN
	.globl _bUSB_RX_LEN
	.globl _USB_DEV_AD
	.globl _UDEV_CTRL
	.globl _SBUF
	.globl _SCON
	.globl _T2CAP1
	.globl _T2CAP1L
	.globl _T2CAP1H
	.globl _RCAP2
	.globl _RCAP2L
	.globl _RCAP2H
	.globl _T2COUNT
	.globl _TL2
	.globl _TH2
	.globl _T2MOD
	.globl _T2CON
	.globl _TH1
	.globl _TL0
	.globl _TH0
	.globl _TMOD
	.globl _TCON
	.globl _P1_DIR_PU
	.globl _P1_MOD_OC
	.globl _P1
	.globl _PCON
	.globl _IE_EX
	.globl _IE
	.globl _CLOCK_CFG
	.globl _SAFE_MODE
	.globl _buf
	.globl _oled_put_str_PARM_2
	.globl _oled_set_cursor_PARM_2
	.globl _dshot_tel_decode_erpm_PARM_2
	.globl _frame
	.globl _millis_tick
	.globl _timer2_flag
	.globl _timer2_Init
	.globl _timer2_isr
	.globl _timer0_Init
	.globl _dshot_tel_decode_erpm
	.globl _crc_calc
	.globl _send_dshot_frame
	.globl _dshot_arm_nonblocking
	.globl _i2c_start
	.globl _i2c_stop
	.globl _i2c_write
	.globl _i2c_write32
	.globl _oled_cmd
	.globl _oled_init
	.globl _oled_set_cursor
	.globl _oled_clear
	.globl _oled_putc
	.globl _oled_put_str
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
	.area RSEG    (ABS,DATA)
	.org 0x0000
_SAFE_MODE	=	0x00a1
_CLOCK_CFG	=	0x00b9
_IE	=	0x00a8
_IE_EX	=	0x00e8
_PCON	=	0x0087
_P1	=	0x0090
_P1_MOD_OC	=	0x0092
_P1_DIR_PU	=	0x0093
_TCON	=	0x0088
_TMOD	=	0x0089
_TH0	=	0x008c
_TL0	=	0x008a
_TH1	=	0x008d
_T2CON	=	0x00c8
_T2MOD	=	0x00c9
_TH2	=	0x00cd
_TL2	=	0x00cc
_T2COUNT	=	0xcdcc
_RCAP2H	=	0x00cb
_RCAP2L	=	0x00ca
_RCAP2	=	0xcbca
_T2CAP1H	=	0x00cf
_T2CAP1L	=	0x00ce
_T2CAP1	=	0xcfce
_SCON	=	0x0098
_SBUF	=	0x0099
_UDEV_CTRL	=	0x00d1
_USB_DEV_AD	=	0x00e3
_bUSB_RX_LEN	=	0x00db
_USB_INT_EN	=	0x00e1
_USB_CTRL	=	0x00e2
_USB_INT_FG	=	0x00d8
_USB_INT_ST	=	0x00d9
_UEP0_DMA	=	0x00ec
_UEP0_CTRL	=	0x00dc
_UEP0_T_LEN	=	0x00dd
_UEP1_DMA	=	0x00ee
_UEP1_CTRL	=	0x00d2
_UEP1_T_LEN	=	0x00d3
_UEP2_DMA	=	0x00e4
_UEP2_CTRL	=	0x00d4
_UEP2_T_LEN	=	0x00d5
_UEP2_3_MOD	=	0x00eb
_UEP4_1_MOD	=	0x00ea
_SPI0_SETUP	=	0x00fc
_SPI0_CK_SE	=	0x00fb
_SPI0_CTRL	=	0x00fa
_SPI0_DATA	=	0x00f9
_SPI0_STAT	=	0x00f8
;--------------------------------------------------------
; special function bits
;--------------------------------------------------------
	.area RSEG    (ABS,DATA)
	.org 0x0000
_P1_0	=	0x0090
_P1_1	=	0x0091
_P1_2	=	0x0092
_P1_3	=	0x0093
_P1_4	=	0x0094
_P1_5	=	0x0095
_P1_6	=	0x0096
_P1_7	=	0x0097
_P3_0	=	0x00b0
_P3_1	=	0x00b1
_P3_2	=	0x00b2
_P3_3	=	0x00b3
_P3_4	=	0x00b4
_P3_5	=	0x00b5
_P3_6	=	0x00b6
_P3_7	=	0x00b7
_EA	=	0x00af
;--------------------------------------------------------
; overlayable register banks
;--------------------------------------------------------
	.area REG_BANK_0	(REL,OVR,DATA)
	.ds 8
;--------------------------------------------------------
; internal ram data
;--------------------------------------------------------
	.area DSEG    (DATA)
_timer2_flag::
	.ds 1
_millis_tick::
	.ds 1
_frame::
	.ds 2
_dshot_tel_decode_erpm_PARM_2:
	.ds 3
_dshot_tel_decode_erpm_gcr20_10000_64:
	.ds 4
_dshot_arm_nonblocking_ticks_10000_175:
	.ds 1
_dshot_arm_nonblocking_past_time_10000_175:
	.ds 1
_oled_set_cursor_PARM_2:
	.ds 1
_oled_put_str_PARM_2:
	.ds 2
_main_is_armed_10001_211:
	.ds 1
_main_last_throttle_10001_211:
	.ds 2
_main_millis_dshot_last_10001_211:
	.ds 1
_main_millis_oled_last_10001_211:
	.ds 1
_main_millis_throttle_last_10001_211:
	.ds 1
_main_erpm_10001_211:
	.ds 4
_main_raw21_30002_216:
	.ds 4
;--------------------------------------------------------
; overlayable items in internal ram
;--------------------------------------------------------
	.area	OSEG    (OVR,DATA)
_crc_calc_PARM_2:
	.ds 1
	.area	OSEG    (OVR,DATA)
	.area	OSEG    (OVR,DATA)
	.area	OSEG    (OVR,DATA)
_dshot_tel_read_raw21_b0_10000_130:
	.ds 1
	.area	OSEG    (OVR,DATA)
;--------------------------------------------------------
; Stack segment in internal ram
;--------------------------------------------------------
	.area SSEG
__start__stack:
	.ds	1

;--------------------------------------------------------
; indirectly addressable internal ram data
;--------------------------------------------------------
	.area ISEG    (DATA)
;--------------------------------------------------------
; absolute internal ram data
;--------------------------------------------------------
	.area IABS    (ABS,DATA)
	.area IABS    (ABS,DATA)
;--------------------------------------------------------
; bit data
;--------------------------------------------------------
	.area BSEG    (BIT)
_i2c_write_sloc0_1_0:
	.ds 1
;--------------------------------------------------------
; paged external ram data
;--------------------------------------------------------
	.area PSEG    (PAG,XDATA)
;--------------------------------------------------------
; uninitialized external ram data
;--------------------------------------------------------
	.area XSEG    (XDATA)
_buf::
	.ds 32
;--------------------------------------------------------
; absolute external ram data
;--------------------------------------------------------
	.area XABS    (ABS,XDATA)
;--------------------------------------------------------
; initialized external ram data
;--------------------------------------------------------
	.area XISEG   (XDATA)
	.area HOME    (CODE)
	.area GSINIT0 (CODE)
	.area GSINIT1 (CODE)
	.area GSINIT2 (CODE)
	.area GSINIT3 (CODE)
	.area GSINIT4 (CODE)
	.area GSINIT5 (CODE)
	.area GSINIT  (CODE)
	.area GSFINAL (CODE)
	.area CSEG    (CODE)
;--------------------------------------------------------
; interrupt vector
;--------------------------------------------------------
	.area HOME    (CODE)
__interrupt_vect:
	ljmp	__sdcc_gsinit_startup
	reti
	.ds	7
	reti
	.ds	7
	reti
	.ds	7
	reti
	.ds	7
	reti
	.ds	7
	ljmp	_timer2_isr
; restartable atomic support routines
	.ds	2
sdcc_atomic_exchange_rollback_start::
	nop
	nop
sdcc_atomic_exchange_pdata_impl:
	movx	a, @r0
	mov	r3, a
	mov	a, r2
	movx	@r0, a
	sjmp	sdcc_atomic_exchange_exit
	nop
	nop
sdcc_atomic_exchange_xdata_impl:
	movx	a, @dptr
	mov	r3, a
	mov	a, r2
	movx	@dptr, a
	sjmp	sdcc_atomic_exchange_exit
sdcc_atomic_compare_exchange_idata_impl:
	mov	a, @r0
	cjne	a, ar2, .+#5
	mov	a, r3
	mov	@r0, a
	ret
	nop
sdcc_atomic_compare_exchange_pdata_impl:
	movx	a, @r0
	cjne	a, ar2, .+#5
	mov	a, r3
	movx	@r0, a
	ret
	nop
sdcc_atomic_compare_exchange_xdata_impl:
	movx	a, @dptr
	cjne	a, ar2, .+#5
	mov	a, r3
	movx	@dptr, a
	ret
sdcc_atomic_exchange_rollback_end::

sdcc_atomic_exchange_gptr_impl::
	jnb	b.6, sdcc_atomic_exchange_xdata_impl
	mov	r0, dpl
	jb	b.5, sdcc_atomic_exchange_pdata_impl
sdcc_atomic_exchange_idata_impl:
	mov	a, r2
	xch	a, @r0
	mov	dpl, a
	ret
sdcc_atomic_exchange_exit:
	mov	dpl, r3
	ret
sdcc_atomic_compare_exchange_gptr_impl::
	jnb	b.6, sdcc_atomic_compare_exchange_xdata_impl
	mov	r0, dpl
	jb	b.5, sdcc_atomic_compare_exchange_pdata_impl
	sjmp	sdcc_atomic_compare_exchange_idata_impl
;--------------------------------------------------------
; global & static initialisations
;--------------------------------------------------------
	.area HOME    (CODE)
	.area GSINIT  (CODE)
	.area GSFINAL (CODE)
	.area GSINIT  (CODE)
	.globl __sdcc_gsinit_startup
	.globl __sdcc_program_startup
	.globl __start__stack
	.globl __mcs51_genXINIT
	.globl __mcs51_genXRAMCLEAR
	.globl __mcs51_genRAMCLEAR
;------------------------------------------------------------
;Allocation info for local variables in function 'dshot_arm_nonblocking'
;------------------------------------------------------------
;ticks         Allocated with name '_dshot_arm_nonblocking_ticks_10000_175'
;past_time     Allocated with name '_dshot_arm_nonblocking_past_time_10000_175'
;time_now      Allocated to registers r7 
;frame         Allocated to registers r5 r6 
;------------------------------------------------------------
;	../dshot.c:189: static uint8_t ticks = 0; // declare static ticks for tracking
	mov	_dshot_arm_nonblocking_ticks_10000_175,#0x00
;	../dshot.c:191: static uint8_t past_time = 0;
	mov	_dshot_arm_nonblocking_past_time_10000_175,#0x00
;	../timer.c:4: volatile uint8_t timer2_flag = 0;
	mov	_timer2_flag,#0x00
;	../timer.c:5: volatile uint8_t millis_tick = 0;
	mov	_millis_tick,#0x00
	.area GSFINAL (CODE)
	ljmp	__sdcc_program_startup
;--------------------------------------------------------
; Home
;--------------------------------------------------------
	.area HOME    (CODE)
	.area HOME    (CODE)
__sdcc_program_startup:
	ljmp	_main
;	return from main will return to caller
;--------------------------------------------------------
; code
;--------------------------------------------------------
	.area CSEG    (CODE)
;------------------------------------------------------------
;Allocation info for local variables in function 'timer2_Init'
;------------------------------------------------------------
;	../timer.c:7: void timer2_Init(void)
;	-----------------------------------------
;	 function timer2_Init
;	-----------------------------------------
_timer2_Init:
	ar7 = 0x07
	ar6 = 0x06
	ar5 = 0x05
	ar4 = 0x04
	ar3 = 0x03
	ar2 = 0x02
	ar1 = 0x01
	ar0 = 0x00
;	../timer.c:9: T2CON &= ~(RCLK | TCLK); // clear bits to select non-serial port baud rate generator mode.
	anl	_T2CON,#0xcf
;	../timer.c:10: T2CON &= ~(C_T2);        // clear to select internal clock
	anl	_T2CON,#0xfd
;	../timer.c:11: T2MOD &= ~(bT2_CLK);     // Timer2 clock is Fsys/12
	anl	_T2MOD,#0xbf
;	../timer.c:12: T2CON &= ~(CP_RL2);      // clear to select 16-bit reload timer/counter function of Timer2.
	anl	_T2CON,#0xfe
;	../timer.c:13: RCAP2 = T2_Value;        // (reload value) 23.1Mhz/12 = 1.925Mhz, For 200HZ (1.925Mhz/200)=9625 and 65535-9625 = 55910
	mov	((_RCAP2 >> 0) & 0xFF),#0x7a
	mov	((_RCAP2 >> 8) & 0xFF),#0xf8
;	../timer.c:14: T2COUNT = T2_Value;      // Initialize with same value as reload value
	mov	((_T2COUNT >> 0) & 0xFF),#0x7a
	mov	((_T2COUNT >> 8) & 0xFF),#0xf8
;	../timer.c:15: T2CON |= TR2;            // Initialize timer2
	orl	_T2CON,#0x04
;	../timer.c:16: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'timer2_isr'
;------------------------------------------------------------
;	../timer.c:18: void timer2_isr(void) __interrupt(5)
;	-----------------------------------------
;	 function timer2_isr
;	-----------------------------------------
_timer2_isr:
	push	acc
;	../timer.c:20: T2CON &= ~TF2_CAP1F;
	anl	_T2CON,#0x7f
;	../timer.c:22: P1 ^= 0x02;
	xrl	_P1,#0x02
;	../timer.c:23: millis_tick++;
	mov	a,_millis_tick
	inc	a
	mov	_millis_tick,a
;	../timer.c:25: }
	pop	acc
	reti
;	eliminated unneeded mov psw,# (no regs used in bank)
;	eliminated unneeded push/pop not_psw
;	eliminated unneeded push/pop dpl
;	eliminated unneeded push/pop dph
;	eliminated unneeded push/pop b
;------------------------------------------------------------
;Allocation info for local variables in function 'timer0_Init'
;------------------------------------------------------------
;	../timer.c:27: void timer0_Init(void) // timer0 with auto-reload
;	-----------------------------------------
;	 function timer0_Init
;	-----------------------------------------
_timer0_Init:
;	../timer.c:29: TMOD |= bT0_M1;              // set 8-bit auto-reload.
	orl	_TMOD,#0x02
;	../timer.c:30: TH0 = 0x00;                  // reload value set to 0
	mov	_TH0,#0x00
;	../timer.c:31: T2MOD |= bTMR_CLK | bT0_CLK; // set timer clock to Fsys
	orl	_T2MOD,#0x90
;	../timer.c:32: TCON |= TR0;                 // enable Timer 0
	orl	_TCON,#0x10
;	../timer.c:33: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'dshot_tel_decode_erpm'
;------------------------------------------------------------
;erpm_out      Allocated with name '_dshot_tel_decode_erpm_PARM_2'
;gcr20         Allocated with name '_dshot_tel_decode_erpm_gcr20_10000_64'
;decoded       Allocated to registers r2 r3 
;i             Allocated to registers r1 
;sym           Allocated to registers 
;nibble        Allocated to registers r7 
;payload       Allocated to registers r6 r7 
;crc           Allocated to registers r2 
;calc_crc      Allocated to registers r3 
;period_us     Allocated to registers r6 r7 
;------------------------------------------------------------
;	../dshot.c:45: uint16_t dshot_tel_decode_erpm(uint32_t gcr20, uint32_t *erpm_out)
;	-----------------------------------------
;	 function dshot_tel_decode_erpm
;	-----------------------------------------
_dshot_tel_decode_erpm:
	mov	_dshot_tel_decode_erpm_gcr20_10000_64,dpl
	mov	(_dshot_tel_decode_erpm_gcr20_10000_64 + 1),dph
	mov	(_dshot_tel_decode_erpm_gcr20_10000_64 + 2),b
	mov	(_dshot_tel_decode_erpm_gcr20_10000_64 + 3),a
;	../dshot.c:47: uint16_t decoded = 0;
	mov	r2,#0x00
	mov	r3,#0x00
;	../dshot.c:51: for (i = 0; i < 4; i++)
	mov	r1,#0x00
	mov	r0,#0x00
00110$:
;	../dshot.c:53: uint8_t sym = (uint8_t)((gcr20 >> (15 - (i * 5))) & 0x1F);
	mov	a,r0
	mov	b,#0x05
	mul	ab
	setb	c
	subb	a,#0x0f
	cpl	a
	mov	b, a
	inc	b
	mov	r7,_dshot_tel_decode_erpm_gcr20_10000_64
	mov	r6,(_dshot_tel_decode_erpm_gcr20_10000_64 + 1)
	mov	r5,(_dshot_tel_decode_erpm_gcr20_10000_64 + 2)
	mov	r4,(_dshot_tel_decode_erpm_gcr20_10000_64 + 3)
	sjmp	00151$
00150$:
	clr	c
	mov	a,r4
	rrc	a
	mov	r4,a
	mov	a,r5
	rrc	a
	mov	r5,a
	mov	a,r6
	rrc	a
	mov	r6,a
	mov	a,r7
	rrc	a
	mov	r7,a
00151$:
	djnz	b,00150$
	mov	a,#0x1f
	anl	a,r7
;	../dshot.c:54: uint8_t nibble = gcr_decode_table[sym];
	mov	dptr,#_gcr_decode_table
	movc	a,@a+dptr
	mov	r7,a
;	../dshot.c:55: if (nibble == 0xFF)
	cjne	r7,#0xff,00102$
;	../dshot.c:57: return 0xE0 | i; // Invalid GCR symbol (bad read / noise)
	mov	a,#0xe0
	orl	a,r1
	mov	r6,a
	mov	r5,#0x00
	mov	dpl, r6
	mov	dph, r5
	ret
00102$:
;	../dshot.c:59: decoded = (decoded << 4) | nibble;
	mov	ar5,r2
	mov	a,r3
	swap	a
	anl	a,#0xf0
	xch	a,r5
	swap	a
	xch	a,r5
	xrl	a,r5
	xch	a,r5
	anl	a,#0xf0
	xch	a,r5
	xrl	a,r5
	mov	r6,a
	mov	r4,#0x00
	mov	a,r7
	orl	a,r5
	mov	r2,a
	mov	a,r4
	orl	a,r6
	mov	r3,a
;	../dshot.c:51: for (i = 0; i < 4; i++)
	inc	r0
	mov	ar1,r0
	cjne	r0,#0x04,00154$
00154$:
	jc	00110$
;	../dshot.c:63: uint16_t payload = decoded >> 4; // 12 bits: eeemmmmmmmmm
	mov	ar6,r2
	mov	a,r3
	swap	a
	xch	a,r6
	swap	a
	anl	a,#0x0f
	xrl	a,r6
	xch	a,r6
	anl	a,#0x0f
	xch	a,r6
	xrl	a,r6
	xch	a,r6
	mov	r7,a
;	../dshot.c:64: uint8_t crc = decoded & 0x0F;
	anl	ar2,#0x0f
;	../dshot.c:65: uint8_t calc_crc = (~(payload ^ (payload >> 4) ^ (payload >> 8))) & 0x0F;
	mov	ar4,r6
	mov	a,r7
	swap	a
	xch	a,r4
	swap	a
	anl	a,#0x0f
	xrl	a,r4
	xch	a,r4
	anl	a,#0x0f
	xch	a,r4
	xrl	a,r4
	xch	a,r4
	mov	ar3,r6
	mov	a,r4
	xrl	ar3,a
	mov	ar5,r7
	mov	a,r5
	xrl	ar3,a
	mov	a,r3
	cpl	a
	mov	r3,a
	anl	ar3,#0x0f
;	../dshot.c:67: if (crc != calc_crc)
	mov	a,r2
	cjne	a,ar3,00156$
	sjmp	00105$
00156$:
;	../dshot.c:69: return 0xE4; // CRC mismatch
	mov	dptr,#0x00e4
	ret
00105$:
;	../dshot.c:73: if (payload == 0x0FFF)
	mov	ar4,r6
	mov	ar5,r7
	cjne	r4,#0xff,00107$
	cjne	r5,#0x0f,00107$
;	../dshot.c:75: *erpm_out = 0;
	mov	r1,_dshot_tel_decode_erpm_PARM_2
	mov	r2,(_dshot_tel_decode_erpm_PARM_2 + 1)
	mov	r3,(_dshot_tel_decode_erpm_PARM_2 + 2)
	mov	dpl,r1
	mov	dph,r2
	mov	b,r3
	clr	a
	lcall	__gptrput
	inc	dptr
	lcall	__gptrput
	inc	dptr
	lcall	__gptrput
	inc	dptr
	lcall	__gptrput
;	../dshot.c:76: return 1;
	mov	dptr,#0x0001
	ret
00107$:
;	../dshot.c:80: uint16_t period_us = (payload & 0x01FF) << ((payload >> 9) & 0x07);
	anl	ar5,#0x01
	mov	a,r7
	clr	c
	rrc	a
	mov	r6,a
	anl	ar6,#0x07
	mov	b,r6
	inc	b
	sjmp	00160$
00159$:
	mov	a,r4
	add	a,r4
	mov	r4,a
	mov	a,r5
	rlc	a
	mov	r5,a
00160$:
	djnz	b,00159$
	mov	ar6,r4
	mov	ar7,r5
;	../dshot.c:81: if (period_us == 0)
	mov	a,r4
	orl	a,r5
	jnz	00109$
;	../dshot.c:83: *erpm_out = 0;
	mov	r3,_dshot_tel_decode_erpm_PARM_2
	mov	r4,(_dshot_tel_decode_erpm_PARM_2 + 1)
	mov	r5,(_dshot_tel_decode_erpm_PARM_2 + 2)
	mov	dpl,r3
	mov	dph,r4
	mov	b,r5
	clr	a
	lcall	__gptrput
	inc	dptr
	lcall	__gptrput
	inc	dptr
	lcall	__gptrput
	inc	dptr
	lcall	__gptrput
;	../dshot.c:84: return 0;
	mov	dptr,#0x0000
	ret
00109$:
;	../dshot.c:89: *erpm_out = (60000000UL / period_us); // returns eRPM / 100
	mov	r3,_dshot_tel_decode_erpm_PARM_2
	mov	r4,(_dshot_tel_decode_erpm_PARM_2 + 1)
	mov	r5,(_dshot_tel_decode_erpm_PARM_2 + 2)
	mov	__divulong_PARM_2,r6
	mov	(__divulong_PARM_2 + 1),r7
	mov	(__divulong_PARM_2 + 2),#0x00
	mov	(__divulong_PARM_2 + 3),#0x00
	mov	dptr,#0x8700
	mov	b, #0x93
	mov	a, #0x03
	push	ar5
	push	ar4
	push	ar3
	lcall	__divulong
	mov	r1, dpl
	mov	r2, dph
	mov	r6, b
	mov	r7, a
	pop	ar3
	pop	ar4
	pop	ar5
	mov	dpl,r3
	mov	dph,r4
	mov	b,r5
	mov	a,r1
	lcall	__gptrput
	inc	dptr
	mov	a,r2
	lcall	__gptrput
	inc	dptr
	mov	a,r6
	lcall	__gptrput
	inc	dptr
	mov	a,r7
	lcall	__gptrput
;	../dshot.c:90: return 1;
	mov	dptr,#0x0001
;	../dshot.c:91: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'crc_calc'
;------------------------------------------------------------
;request_telemetry Allocated with name '_crc_calc_PARM_2'
;throttle      Allocated to registers r6 r7 
;frame         Allocated to registers r4 r5 
;crc           Allocated to registers r6 r7 
;------------------------------------------------------------
;	../dshot.c:94: uint16_t crc_calc(uint16_t throttle, uint8_t request_telemetry)
;	-----------------------------------------
;	 function crc_calc
;	-----------------------------------------
_crc_calc:
	mov	r6, dpl
	mov	r7, dph
;	../dshot.c:96: uint16_t frame = (throttle << 1) | (request_telemetry ? 1 : 0); // append telemetry bit
	mov	a,r6
	add	a,r6
	mov	r6,a
	mov	a,r7
	rlc	a
	mov	r7,a
	mov	a,_crc_calc_PARM_2
	jz	00103$
	mov	r4,#0x01
	mov	r5,#0x00
	sjmp	00104$
00103$:
	mov	r4,#0x00
	mov	r5,#0x00
00104$:
	mov	a,r6
	orl	ar4,a
	mov	a,r7
	orl	ar5,a
;	../dshot.c:98: uint16_t crc = (~(frame ^ (frame >> 4) ^ (frame >> 8))) & 0x0F; // shift the frame right by 4 and 8 and XOR to get checksum. then mask the garbage bits preserving the 4 bit crc lsb
	mov	ar6,r4
	mov	a,r5
	swap	a
	xch	a,r6
	swap	a
	anl	a,#0x0f
	xrl	a,r6
	xch	a,r6
	anl	a,#0x0f
	xch	a,r6
	xrl	a,r6
	xch	a,r6
	mov	r7,a
	mov	a,r4
	xrl	ar6,a
	mov	a,r5
	xrl	ar7,a
	mov	ar2,r5
	mov	r3,#0x00
	mov	a,r2
	xrl	ar6,a
	mov	a,r3
	xrl	ar7,a
	mov	a,r6
	cpl	a
	mov	r6,a
	mov	a,r7
	cpl	a
	anl	ar6,#0x0f
	mov	r7,#0x00
;	../dshot.c:100: return (frame << 4) | crc;
	mov	a,r5
	swap	a
	anl	a,#0xf0
	xch	a,r4
	swap	a
	xch	a,r4
	xrl	a,r4
	xch	a,r4
	anl	a,#0xf0
	xch	a,r4
	xrl	a,r4
	mov	r5,a
	mov	a,r6
	orl	a,r4
	mov	dpl,a
	mov	a,r7
	orl	a,r5
	mov	dph,a
;	../dshot.c:101: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'crc_decode'
;------------------------------------------------------------
;tel_frame     Allocated to registers r6 r7 
;crc_value     Allocated to registers 
;------------------------------------------------------------
;	../dshot.c:103: uint16_t crc_decode(uint16_t tel_frame)
;	-----------------------------------------
;	 function crc_decode
;	-----------------------------------------
_crc_decode:
	mov	r6, dpl
;	../dshot.c:106: uint8_t crc_value = tel_frame & 0b0000000000001111;
	anl	ar6,#0x0f
;	../dshot.c:107: return crc_value;
	mov	r7,#0x00
	mov	dpl, r6
	mov	dph, r7
;	../dshot.c:108: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'send_dshot_frame'
;------------------------------------------------------------
;frame         Allocated to registers r6 r7 
;------------------------------------------------------------
;	../dshot.c:110: void send_dshot_frame(uint16_t frame)
;	-----------------------------------------
;	 function send_dshot_frame
;	-----------------------------------------
_send_dshot_frame:
	mov	r6, dpl
	mov	r7, dph
;	../dshot.c:112: EA = 0; // disable global interrupt
;	assignBit
	clr	_EA
;	../dshot.c:113: SEND_BIT(frame, 0x8000);
	mov	a,r7
	jnb	acc.7,00102$
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
	nop	
	nop	
	sjmp	00103$
00102$:
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
00103$:
;	../dshot.c:114: SEND_BIT(frame, 0x4000);
	mov	a,r7
	jnb	acc.6,00105$
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
	nop	
	nop	
	sjmp	00106$
00105$:
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
00106$:
;	../dshot.c:115: SEND_BIT(frame, 0x2000);
	mov	a,r7
	jnb	acc.5,00108$
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
	nop	
	nop	
	sjmp	00109$
00108$:
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
00109$:
;	../dshot.c:116: SEND_BIT(frame, 0x1000);
	mov	a,r7
	jnb	acc.4,00111$
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
	nop	
	nop	
	sjmp	00112$
00111$:
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
00112$:
;	../dshot.c:117: SEND_BIT(frame, 0x0800);
	mov	a,r7
	jnb	acc.3,00114$
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
	nop	
	nop	
	sjmp	00115$
00114$:
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
00115$:
;	../dshot.c:118: SEND_BIT(frame, 0x0400);
	mov	a,r7
	jnb	acc.2,00117$
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
	nop	
	nop	
	sjmp	00118$
00117$:
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
00118$:
;	../dshot.c:119: SEND_BIT(frame, 0x0200);
	mov	a,r7
	jnb	acc.1,00120$
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
	nop	
	nop	
	sjmp	00121$
00120$:
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
00121$:
;	../dshot.c:120: SEND_BIT(frame, 0x0100);
	mov	a,r7
	jnb	acc.0,00123$
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
	nop	
	nop	
	sjmp	00124$
00123$:
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
00124$:
;	../dshot.c:121: SEND_BIT(frame, 0x0080);
	mov	a,r6
	jnb	acc.7,00126$
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
	nop	
	nop	
	sjmp	00127$
00126$:
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
00127$:
;	../dshot.c:122: SEND_BIT(frame, 0x0040);
	mov	a,r6
	jnb	acc.6,00129$
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
	nop	
	nop	
	sjmp	00130$
00129$:
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
00130$:
;	../dshot.c:123: SEND_BIT(frame, 0x0020);
	mov	a,r6
	jnb	acc.5,00132$
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
	nop	
	nop	
	sjmp	00133$
00132$:
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
00133$:
;	../dshot.c:124: SEND_BIT(frame, 0x0010);
	mov	a,r6
	jnb	acc.4,00135$
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
	nop	
	nop	
	sjmp	00136$
00135$:
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
00136$:
;	../dshot.c:125: SEND_BIT(frame, 0x0008);
	mov	a,r6
	jnb	acc.3,00138$
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
	nop	
	nop	
	sjmp	00139$
00138$:
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
00139$:
;	../dshot.c:126: SEND_BIT(frame, 0x0004);
	mov	a,r6
	jnb	acc.2,00141$
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
	nop	
	nop	
	sjmp	00142$
00141$:
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
00142$:
;	../dshot.c:127: SEND_BIT(frame, 0x0002);
	mov	a,r6
	jnb	acc.1,00144$
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
	nop	
	nop	
	sjmp	00145$
00144$:
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
00145$:
;	../dshot.c:128: SEND_BIT(frame, 0x0001);
	mov	a,r6
	jnb	acc.0,00147$
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
	nop	
	nop	
	sjmp	00148$
00147$:
;	assignBit
	clr	_P1_7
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
;	assignBit
	setb	_P1_7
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
00148$:
;	../dshot.c:129: EA = 1;
;	assignBit
	setb	_EA
;	../dshot.c:130: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'dshot_tel_read_raw21'
;------------------------------------------------------------
;timeout       Allocated to registers r4 
;b2            Allocated to registers r7 
;b1            Allocated to registers r6 
;b0            Allocated with name '_dshot_tel_read_raw21_b0_10000_130'
;------------------------------------------------------------
;	../dshot.c:132: uint32_t dshot_tel_read_raw21(void)
;	-----------------------------------------
;	 function dshot_tel_read_raw21
;	-----------------------------------------
_dshot_tel_read_raw21:
;	../dshot.c:135: uint8_t b2 = 0, b1 = 0, b0 = 0;
	mov	r7,#0x00
	mov	r6,#0x00
	mov	_dshot_tel_read_raw21_b0_10000_130,r7
;	../dshot.c:137: EA = 0;
;	assignBit
	clr	_EA
;	../dshot.c:138: WAIT_17us(); // known minimum delay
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
;	../dshot.c:141: while (RX_PIN && --timeout)
	mov	r4,#0xff
00102$:
	jnb	_P1_7,00104$
	djnz	r4,00102$
00104$:
;	../dshot.c:144: if (timeout == 0)
	mov	a,r4
	jnz	00106$
;	../dshot.c:146: EA = 1;
;	assignBit
	setb	_EA
;	../dshot.c:147: return 0;
	mov	dptr,#0x0000
	clr	a
	mov	b,a
	ret
00106$:
;	../dshot.c:151: NOP_TEL_HALF();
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
;	../dshot.c:155: SAMPLE_BIT(b2, 0x10);
	jnb	_P1_7,00108$
	mov	r7,#0x10
00108$:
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
;	../dshot.c:156: SAMPLE_BIT(b2, 0x08);
	jnb	_P1_7,00110$
	orl	ar7,#0x08
00110$:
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
;	../dshot.c:157: SAMPLE_BIT(b2, 0x04);
	jnb	_P1_7,00112$
	orl	ar7,#0x04
00112$:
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
;	../dshot.c:158: SAMPLE_BIT(b2, 0x02);
	jnb	_P1_7,00114$
	orl	ar7,#0x02
00114$:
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
;	../dshot.c:159: SAMPLE_BIT(b2, 0x01);
	jnb	_P1_7,00116$
	orl	ar7,#0x01
00116$:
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
;	../dshot.c:162: SAMPLE_BIT(b1, 0x80);
	jnb	_P1_7,00118$
	mov	r6,#0x80
00118$:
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
;	../dshot.c:163: SAMPLE_BIT(b1, 0x40);
	jnb	_P1_7,00120$
	orl	ar6,#0x40
00120$:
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
;	../dshot.c:164: SAMPLE_BIT(b1, 0x20);
	jnb	_P1_7,00122$
	orl	ar6,#0x20
00122$:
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
;	../dshot.c:165: SAMPLE_BIT(b1, 0x10);
	jnb	_P1_7,00124$
	orl	ar6,#0x10
00124$:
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
;	../dshot.c:166: SAMPLE_BIT(b1, 0x08);
	jnb	_P1_7,00126$
	orl	ar6,#0x08
00126$:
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
;	../dshot.c:167: SAMPLE_BIT(b1, 0x04);
	jnb	_P1_7,00128$
	orl	ar6,#0x04
00128$:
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
;	../dshot.c:168: SAMPLE_BIT(b1, 0x02);
	jnb	_P1_7,00130$
	orl	ar6,#0x02
00130$:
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
;	../dshot.c:169: SAMPLE_BIT(b1, 0x01);
	jnb	_P1_7,00132$
	orl	ar6,#0x01
00132$:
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
;	../dshot.c:172: SAMPLE_BIT(b0, 0x80);
	jnb	_P1_7,00134$
	mov	_dshot_tel_read_raw21_b0_10000_130,#0x80
00134$:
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
;	../dshot.c:173: SAMPLE_BIT(b0, 0x40);
	jnb	_P1_7,00136$
	orl	_dshot_tel_read_raw21_b0_10000_130,#0x40
00136$:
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
;	../dshot.c:174: SAMPLE_BIT(b0, 0x20);
	jnb	_P1_7,00138$
	orl	_dshot_tel_read_raw21_b0_10000_130,#0x20
00138$:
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
;	../dshot.c:175: SAMPLE_BIT(b0, 0x10);
	jnb	_P1_7,00140$
	orl	_dshot_tel_read_raw21_b0_10000_130,#0x10
00140$:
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
;	../dshot.c:176: SAMPLE_BIT(b0, 0x08);
	jnb	_P1_7,00142$
	orl	_dshot_tel_read_raw21_b0_10000_130,#0x08
00142$:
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
;	../dshot.c:177: SAMPLE_BIT(b0, 0x04);
	jnb	_P1_7,00144$
	orl	_dshot_tel_read_raw21_b0_10000_130,#0x04
00144$:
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
;	../dshot.c:178: SAMPLE_BIT(b0, 0x02);
	jnb	_P1_7,00146$
	orl	_dshot_tel_read_raw21_b0_10000_130,#0x02
00146$:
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
;	../dshot.c:179: SAMPLE_BIT(b0, 0x01);
	jnb	_P1_7,00148$
	orl	_dshot_tel_read_raw21_b0_10000_130,#0x01
00148$:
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
	nop	
	nop	
	nop	
	nop	
	nop	
	nop	
;	../dshot.c:181: EA = 1;
;	assignBit
	setb	_EA
;	../dshot.c:184: return ((uint32_t)b2 << 16) | ((uint32_t)b1 << 8) | b0;
	mov	r4,#0x00
	mov	ar2,r4
	mov	ar3,r7
	mov	r7,#0x00
	mov	ar0,r6
	mov	r1,#0x00
	mov	r5,#0x00
	mov	ar6,r5
	mov	ar5,r1
	mov	ar1,r0
	clr	a
	orl	ar7,a
	mov	a,r1
	orl	ar4,a
	mov	a,r5
	orl	ar3,a
	mov	a,r6
	orl	ar2,a
	mov	r0,_dshot_tel_read_raw21_b0_10000_130
	clr	a
	mov	r1,a
	mov	r5,a
	mov	r6,a
	mov	a,r0
	orl	ar7,a
	mov	a,r1
	orl	ar4,a
	mov	a,r5
	orl	ar3,a
	mov	a,r6
	orl	ar2,a
	mov	dpl, r7
	mov	dph, r4
	mov	b, r3
	mov	a, r2
;	../dshot.c:185: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'dshot_arm_nonblocking'
;------------------------------------------------------------
;ticks         Allocated with name '_dshot_arm_nonblocking_ticks_10000_175'
;past_time     Allocated with name '_dshot_arm_nonblocking_past_time_10000_175'
;time_now      Allocated to registers r7 
;frame         Allocated to registers r5 r6 
;------------------------------------------------------------
;	../dshot.c:187: uint8_t dshot_arm_nonblocking(void)
;	-----------------------------------------
;	 function dshot_arm_nonblocking
;	-----------------------------------------
_dshot_arm_nonblocking:
;	../dshot.c:193: time_now = millis_tick - past_time;
	mov	a,_millis_tick
	clr	c
	subb	a,_dshot_arm_nonblocking_past_time_10000_175
	mov	r7,a
;	../dshot.c:194: uint16_t frame = crc_calc(0, 0); // send 0 for arming
	mov	_crc_calc_PARM_2,#0x00
	mov	dptr,#0x0000
	push	ar7
	lcall	_crc_calc
	mov	r5, dpl
	mov	r6, dph
	pop	ar7
;	../dshot.c:196: if (time_now >= 5) // 5 ticks = 5 ms; frame frequency is around 200Hz
	cjne	r7,#0x05,00120$
00120$:
	jc	00105$
;	../dshot.c:198: past_time = millis_tick;
	mov	_dshot_arm_nonblocking_past_time_10000_175,_millis_tick
;	../dshot.c:199: ticks++;
	inc	_dshot_arm_nonblocking_ticks_10000_175
;	../dshot.c:201: if (ticks >= 200) // should be more than 300ms..200*5 is around 1s
	mov	a,#0x100 - 0xc8
	add	a,_dshot_arm_nonblocking_ticks_10000_175
	jnc	00102$
;	../dshot.c:203: return 1;
	mov	dpl, #0x01
	ret
00102$:
;	../dshot.c:207: send_dshot_frame(frame);
	mov	dpl, r5
	mov	dph, r6
	lcall	_send_dshot_frame
00105$:
;	../dshot.c:210: return 0;
	mov	dpl, #0x00
;	../dshot.c:211: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'i2c_start'
;------------------------------------------------------------
;	../i2c.c:6: void i2c_start(void)
;	-----------------------------------------
;	 function i2c_start
;	-----------------------------------------
_i2c_start:
;	../i2c.c:9: SDA = 1;
;	assignBit
	setb	_P1_5
;	../i2c.c:10: SCL = 1;
;	assignBit
	setb	_P1_4
;	../i2c.c:11: I2C_delay();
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
;	../i2c.c:12: SDA = 0;     // toggle SDA low
;	assignBit
	clr	_P1_5
;	../i2c.c:13: I2C_delay(); // wait for 1Hz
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
;	../i2c.c:14: SCL = 0;     // then toggle SCL 0 to claim the bus
;	assignBit
	clr	_P1_4
;	../i2c.c:15: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'i2c_stop'
;------------------------------------------------------------
;	../i2c.c:17: void i2c_stop(void)
;	-----------------------------------------
;	 function i2c_stop
;	-----------------------------------------
_i2c_stop:
;	../i2c.c:19: SDA = 0;
;	assignBit
	clr	_P1_5
;	../i2c.c:20: I2C_delay();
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
;	../i2c.c:21: SCL = 1;     // toggle SCL high
;	assignBit
	setb	_P1_4
;	../i2c.c:22: I2C_delay(); // wait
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
;	../i2c.c:23: SDA = 1;     // then toggle SDA high to signal end of transmission
;	assignBit
	setb	_P1_5
;	../i2c.c:24: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'i2c_write'
;------------------------------------------------------------
;byte          Allocated to registers r7 
;i             Allocated to registers r6 
;ack           Allocated to registers 
;------------------------------------------------------------
;	../i2c.c:26: uint8_t i2c_write(uint8_t byte)
;	-----------------------------------------
;	 function i2c_write
;	-----------------------------------------
_i2c_write:
	mov	r7, dpl
;	../i2c.c:29: for (uint8_t i = 0; i < 8; i++) // send address
	mov	r6,#0x00
00103$:
	cjne	r6,#0x08,00120$
00120$:
	jnc	00101$
;	../i2c.c:31: SDA = (0x80 & byte) ? 1 : 0; // set SDA state using a mask
	mov	ar5,r7
	anl	ar5,#0x80
;	assignBit
	mov	a,r5
	add	a,#0xff
	mov	_P1_5,c
;	../i2c.c:32: byte <<= 1;                  // shift the MSB by 1 bit
	mov	a,r7
	add	a,r7
	mov	r7,a
;	../i2c.c:33: NOP5();
	nop	
	nop	
	nop	
	nop	
	nop	
;	../i2c.c:34: SCL = 1;     // toggle SCL high
;	assignBit
	setb	_P1_4
;	../i2c.c:35: I2C_delay(); // wait for 1Hz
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
;	../i2c.c:36: SCL = 0;     // toggle SCL low
;	assignBit
	clr	_P1_4
;	../i2c.c:29: for (uint8_t i = 0; i < 8; i++) // send address
	inc	r6
	sjmp	00103$
00101$:
;	../i2c.c:39: SDA = 1;
;	assignBit
	setb	_P1_5
;	../i2c.c:40: SCL = 1;
;	assignBit
	setb	_P1_4
;	../i2c.c:41: I2C_delay();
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
;	../i2c.c:42: uint8_t ack = !SDA; // read SDA pins and assign inverted ACK (gpio pin should be configured as quasi)
	mov	c,_P1_5
	cpl	c
	mov  _i2c_write_sloc0_1_0,c
	clr	a
	rlc	a
	mov	dpl,a
;	../i2c.c:43: SCL = 0;
;	assignBit
	clr	_P1_4
;	../i2c.c:44: return ack;
;	../i2c.c:45: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'i2c_write32'
;------------------------------------------------------------
;wide_byte     Allocated to registers r4 r5 r6 r7 
;ack           Allocated to registers 
;------------------------------------------------------------
;	../i2c.c:47: uint8_t i2c_write32(uint32_t wide_byte)
;	-----------------------------------------
;	 function i2c_write32
;	-----------------------------------------
_i2c_write32:
	mov	r4,dpl
	mov	r5,dph
	mov	r6,b
	mov	r7,a
;	../i2c.c:51: i2c_start();
	push	ar7
	push	ar6
	push	ar5
	push	ar4
	lcall	_i2c_start
;	../i2c.c:52: i2c_write(0x55); // Dummy byte for testing
	mov	dpl, #0x55
	lcall	_i2c_write
	pop	ar4
	pop	ar5
	pop	ar6
	pop	ar7
;	../i2c.c:53: i2c_write((uint8_t)(wide_byte >> 24)); // byte 3 (MSB)
	mov	dpl,r7
	push	ar7
	push	ar6
	push	ar5
	push	ar4
	lcall	_i2c_write
	pop	ar4
	pop	ar5
	pop	ar6
;	../i2c.c:54: i2c_write((uint8_t)(wide_byte >> 16)); // byte 2
	mov	dpl,r6
	push	ar6
	push	ar5
	push	ar4
	lcall	_i2c_write
	pop	ar4
	pop	ar5
;	../i2c.c:55: i2c_write((uint8_t)(wide_byte >> 8));  // byte 1
	mov	dpl,r5
	push	ar5
	push	ar4
	lcall	_i2c_write
	pop	ar4
	pop	ar5
	pop	ar6
	pop	ar7
;	../i2c.c:56: i2c_write((uint8_t)(wide_byte));       // byte 0 (LSB)
	mov	dpl,r4
	lcall	_i2c_write
;	../i2c.c:57: i2c_stop();
	lcall	_i2c_stop
;	../i2c.c:58: return ack; // 1 only if every byte was ACKed
	mov	dpl, #0x01
;	../i2c.c:59: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'oled_cmd'
;------------------------------------------------------------
;c             Allocated to registers r7 
;------------------------------------------------------------
;	../oled.c:11: void oled_cmd(uint8_t c)
;	-----------------------------------------
;	 function oled_cmd
;	-----------------------------------------
_oled_cmd:
	mov	r7, dpl
;	../oled.c:13: i2c_start();
	push	ar7
	lcall	_i2c_start
;	../oled.c:14: i2c_write(OLED_ADDR);
	mov	dpl, #0x78
	lcall	_i2c_write
;	../oled.c:15: i2c_write(0x00); // control byte: next byte is a command
	mov	dpl, #0x00
	lcall	_i2c_write
	pop	ar7
;	../oled.c:16: i2c_write(c);
	mov	dpl, r7
	lcall	_i2c_write
;	../oled.c:17: i2c_stop();
;	../oled.c:18: }
	ljmp	_i2c_stop
;------------------------------------------------------------
;Allocation info for local variables in function 'oled_init'
;------------------------------------------------------------
;	../oled.c:20: void oled_init(void)
;	-----------------------------------------
;	 function oled_init
;	-----------------------------------------
_oled_init:
;	../oled.c:23: oled_cmd(0xAE); // display off
	mov	dpl, #0xae
	lcall	_oled_cmd
;	../oled.c:24: oled_cmd(0xD5);
	mov	dpl, #0xd5
	lcall	_oled_cmd
;	../oled.c:25: oled_cmd(0x80); // clock divide / oscillator
	mov	dpl, #0x80
	lcall	_oled_cmd
;	../oled.c:26: oled_cmd(0xA8);
	mov	dpl, #0xa8
	lcall	_oled_cmd
;	../oled.c:27: oled_cmd(0x3F); // multiplex ratio = 64 rows
	mov	dpl, #0x3f
	lcall	_oled_cmd
;	../oled.c:28: oled_cmd(0xD3);
	mov	dpl, #0xd3
	lcall	_oled_cmd
;	../oled.c:29: oled_cmd(0x00); // display offset = 0
	mov	dpl, #0x00
	lcall	_oled_cmd
;	../oled.c:30: oled_cmd(0x40); // start line = 0
	mov	dpl, #0x40
	lcall	_oled_cmd
;	../oled.c:31: oled_cmd(0x8D);
	mov	dpl, #0x8d
	lcall	_oled_cmd
;	../oled.c:32: oled_cmd(0x14); // charge pump ON
	mov	dpl, #0x14
	lcall	_oled_cmd
;	../oled.c:33: oled_cmd(0x20);
	mov	dpl, #0x20
	lcall	_oled_cmd
;	../oled.c:34: oled_cmd(0x00); // horizontal addressing mode
	mov	dpl, #0x00
	lcall	_oled_cmd
;	../oled.c:35: oled_cmd(0xA1); // segment remap (flip X)
	mov	dpl, #0xa1
	lcall	_oled_cmd
;	../oled.c:36: oled_cmd(0xC8); // COM scan direction (flip Y)
	mov	dpl, #0xc8
	lcall	_oled_cmd
;	../oled.c:37: oled_cmd(0xDA);
	mov	dpl, #0xda
	lcall	_oled_cmd
;	../oled.c:38: oled_cmd(0x12); // COM pins config
	mov	dpl, #0x12
	lcall	_oled_cmd
;	../oled.c:39: oled_cmd(0x81);
	mov	dpl, #0x81
	lcall	_oled_cmd
;	../oled.c:40: oled_cmd(0xCF); // contrast
	mov	dpl, #0xcf
	lcall	_oled_cmd
;	../oled.c:41: oled_cmd(0xD9);
	mov	dpl, #0xd9
	lcall	_oled_cmd
;	../oled.c:42: oled_cmd(0xF1); // pre-charge period
	mov	dpl, #0xf1
	lcall	_oled_cmd
;	../oled.c:43: oled_cmd(0xDB);
	mov	dpl, #0xdb
	lcall	_oled_cmd
;	../oled.c:44: oled_cmd(0x40); // VCOMH deselect level
	mov	dpl, #0x40
	lcall	_oled_cmd
;	../oled.c:45: oled_cmd(0xA4); // output follows RAM contents
	mov	dpl, #0xa4
	lcall	_oled_cmd
;	../oled.c:46: oled_cmd(0xA6); // normal (not inverted)
	mov	dpl, #0xa6
	lcall	_oled_cmd
;	../oled.c:47: oled_cmd(0xAF); // display ON
	mov	dpl, #0xaf
;	../oled.c:48: }
	ljmp	_oled_cmd
;------------------------------------------------------------
;Allocation info for local variables in function 'oled_set_cursor'
;------------------------------------------------------------
;col           Allocated with name '_oled_set_cursor_PARM_2'
;page          Allocated to registers r7 
;------------------------------------------------------------
;	../oled.c:50: void oled_set_cursor(uint8_t page, uint8_t col)
;	-----------------------------------------
;	 function oled_set_cursor
;	-----------------------------------------
_oled_set_cursor:
	mov	r7, dpl
;	../oled.c:52: i2c_start();
	push	ar7
	lcall	_i2c_start
;	../oled.c:53: i2c_write(OLED_ADDR);
	mov	dpl, #0x78
	lcall	_i2c_write
;	../oled.c:54: i2c_write(0x00); // commands follow
	mov	dpl, #0x00
	lcall	_i2c_write
;	../oled.c:55: i2c_write(0x21); // column range
	mov	dpl, #0x21
	lcall	_i2c_write
;	../oled.c:56: i2c_write(col);
	mov	dpl, _oled_set_cursor_PARM_2
	lcall	_i2c_write
;	../oled.c:57: i2c_write(127);
	mov	dpl, #0x7f
	lcall	_i2c_write
;	../oled.c:58: i2c_write(0x22); // page range
	mov	dpl, #0x22
	lcall	_i2c_write
	pop	ar7
;	../oled.c:59: i2c_write(page);
	mov	dpl, r7
	lcall	_i2c_write
;	../oled.c:60: i2c_write(7);
	mov	dpl, #0x07
	lcall	_i2c_write
;	../oled.c:61: i2c_stop();
;	../oled.c:62: }
	ljmp	_i2c_stop
;------------------------------------------------------------
;Allocation info for local variables in function 'oled_clear'
;------------------------------------------------------------
;i             Allocated to registers r6 r7 
;------------------------------------------------------------
;	../oled.c:64: void oled_clear(void)
;	-----------------------------------------
;	 function oled_clear
;	-----------------------------------------
_oled_clear:
;	../oled.c:66: oled_set_cursor(0, 0);
	mov	_oled_set_cursor_PARM_2,#0x00
	mov	dpl, #0x00
	lcall	_oled_set_cursor
;	../oled.c:67: i2c_start();
	lcall	_i2c_start
;	../oled.c:68: i2c_write(OLED_ADDR);
	mov	dpl, #0x78
	lcall	_i2c_write
;	../oled.c:69: i2c_write(0x40); // data follows
	mov	dpl, #0x40
	lcall	_i2c_write
;	../oled.c:70: for (uint16_t i = 0; i < 1024; i++)
	mov	r6,#0x00
	mov	r7,#0x00
00103$:
	mov	ar4,r6
	mov	ar5,r7
	mov	a,#0x100 - 0x04
	add	a,r5
	jc	00101$
;	../oled.c:71: i2c_write(0x00);
	mov	dpl, #0x00
	push	ar7
	push	ar6
	lcall	_i2c_write
	pop	ar6
	pop	ar7
;	../oled.c:70: for (uint16_t i = 0; i < 1024; i++)
	inc	r6
	cjne	r6,#0x00,00103$
	inc	r7
	sjmp	00103$
00101$:
;	../oled.c:72: i2c_stop();
;	../oled.c:73: }
	ljmp	_i2c_stop
;------------------------------------------------------------
;Allocation info for local variables in function 'oled_putc'
;------------------------------------------------------------
;idx           Allocated to registers r7 
;ptr_index     Allocated to registers r6 r7 
;i             Allocated to registers r5 
;------------------------------------------------------------
;	../oled.c:74: void oled_putc(uint8_t idx) // idx = row index in the table
;	-----------------------------------------
;	 function oled_putc
;	-----------------------------------------
_oled_putc:
	mov	r7, dpl
;	../oled.c:76: uint16_t ptr_index = (idx - 32) * 5;
	mov	r6,#0x00
	mov	a,r7
	add	a,#0xe0
	mov	__mulint_PARM_2,a
	mov	a,r6
	addc	a,#0xff
	mov	(__mulint_PARM_2 + 1),a
	mov	dptr,#0x0005
	lcall	__mulint
	mov	r6, dpl
	mov	r7, dph
;	../oled.c:77: i2c_start();
	push	ar7
	push	ar6
	lcall	_i2c_start
;	../oled.c:78: i2c_write(OLED_ADDR);
	mov	dpl, #0x78
	lcall	_i2c_write
;	../oled.c:79: i2c_write(0x40);
	mov	dpl, #0x40
	lcall	_i2c_write
	pop	ar6
	pop	ar7
;	../oled.c:80: for (uint8_t i = 0; i < 5; i++)
	mov	r5,#0x00
00103$:
	cjne	r5,#0x05,00120$
00120$:
	jnc	00101$
;	../oled.c:82: i2c_write(OLED_FONT[ptr_index]);
	mov	a,r6
	add	a, #_OLED_FONT
	mov	dpl,a
	mov	a,r7
	addc	a, #(_OLED_FONT >> 8)
	mov	dph,a
	clr	a
	movc	a,@a+dptr
	mov	dpl,a
	push	ar7
	push	ar6
	push	ar5
	lcall	_i2c_write
	pop	ar5
	pop	ar6
	pop	ar7
;	../oled.c:83: ptr_index = ptr_index + 1;
	mov	ar3,r6
	mov	ar4,r7
	inc	r3
	cjne	r3,#0x00,00122$
	inc	r4
00122$:
	mov	ar6,r3
	mov	ar7,r4
;	../oled.c:80: for (uint8_t i = 0; i < 5; i++)
	inc	r5
	sjmp	00103$
00101$:
;	../oled.c:85: i2c_write(0x00); // 1 blank column between characters
	mov	dpl, #0x00
	lcall	_i2c_write
;	../oled.c:86: i2c_stop();
;	../oled.c:87: }
	ljmp	_i2c_stop
;------------------------------------------------------------
;Allocation info for local variables in function 'oled_put_str'
;------------------------------------------------------------
;len           Allocated with name '_oled_put_str_PARM_2'
;input_str     Allocated to registers r5 r6 r7 
;i             Allocated to registers r4 
;------------------------------------------------------------
;	../oled.c:89: void oled_put_str(uint8_t input_str[32], size_t len)
;	-----------------------------------------
;	 function oled_put_str
;	-----------------------------------------
_oled_put_str:
	mov	r5, dpl
	mov	r6, dph
	mov	r7, b
;	../oled.c:92: for (uint8_t i = 0; i < len; i++)
	mov	r4,#0x00
00105$:
	mov	ar2,r4
	mov	r3,#0x00
	clr	c
	mov	a,r2
	subb	a,_oled_put_str_PARM_2
	mov	a,r3
	subb	a,(_oled_put_str_PARM_2 + 1)
	jnc	00107$
;	../oled.c:94: if (input_str[i] == '\n')
	mov	a,r4
	add	a, r5
	mov	r1,a
	clr	a
	addc	a, r6
	mov	r2,a
	mov	ar3,r7
	mov	dpl,r1
	mov	dph,r2
	mov	b,r3
	lcall	__gptrget
	mov	r3,a
	cjne	r3,#0x0a,00102$
;	../oled.c:96: return;
	ret
00102$:
;	../oled.c:99: oled_putc(input_str[i]);
	mov	dpl, r3
	push	ar7
	push	ar6
	push	ar5
	push	ar4
	lcall	_oled_putc
	pop	ar4
	pop	ar5
	pop	ar6
	pop	ar7
;	../oled.c:92: for (uint8_t i = 0; i < len; i++)
	inc	r4
	sjmp	00105$
00107$:
;	../oled.c:101: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'main'
;------------------------------------------------------------
;is_armed      Allocated with name '_main_is_armed_10001_211'
;throttle      Allocated to registers r5 r6 
;last_throttle Allocated with name '_main_last_throttle_10001_211'
;millis_now    Allocated to registers r7 
;millis_dshot_last Allocated with name '_main_millis_dshot_last_10001_211'
;millis_oled_last Allocated with name '_main_millis_oled_last_10001_211'
;millis_throttle_last Allocated with name '_main_millis_throttle_last_10001_211'
;erpm          Allocated with name '_main_erpm_10001_211'
;raw21         Allocated with name '_main_raw21_30002_216'
;gcr20         Allocated to registers r2 r3 r4 r7 
;------------------------------------------------------------
;	../main.c:14: void main(void)
;	-----------------------------------------
;	 function main
;	-----------------------------------------
_main:
;	../main.c:17: SAFE_MODE = 0x55; // Enter SAFE_MODE step1
	mov	_SAFE_MODE,#0x55
;	../main.c:18: SAFE_MODE = 0xAA; // step2
	mov	_SAFE_MODE,#0xaa
;	../main.c:20: CLOCK_CFG &= ~0x07; // Clear last 3 bits
	anl	_CLOCK_CFG,#0xf8
;	../main.c:21: CLOCK_CFG |= F_24M; // Write new value to aim for 24Mhz (you don't get exact 24Mhz using RC osc unless enabling usb stack which seems to synchronize the clock)
	orl	_CLOCK_CFG,#0x06
;	../main.c:22: SAFE_MODE = 0XAA;   // terminate safe mode by writing any value */
	mov	_SAFE_MODE,#0xaa
;	../main.c:25: P1_MOD_OC = 0xFF;
	mov	_P1_MOD_OC,#0xff
;	../main.c:26: P1_DIR_PU = 0xFF;
	mov	_P1_DIR_PU,#0xff
;	../main.c:28: timer0_Init();
	lcall	_timer0_Init
;	../main.c:29: timer2_Init();
	lcall	_timer2_Init
;	../main.c:31: IE |= ET0 | ET2; // enable Timer2 interrupt
	orl	_IE,#0x22
;	../main.c:32: EA = 1;          // enable global interrupt
;	assignBit
	setb	_EA
;	../main.c:34: uint8_t is_armed = 0;
	mov	_main_is_armed_10001_211,#0x00
;	../main.c:37: uint16_t throttle = 250;
	mov	r5,#0xfa
;	../main.c:38: uint16_t last_throttle = 0;
	clr	a
	mov	r6,a
	mov	_main_last_throttle_10001_211,a
	mov	(_main_last_throttle_10001_211 + 1),a
;	../main.c:41: uint8_t millis_dshot_last = 0;
	mov	_main_millis_dshot_last_10001_211,a
;	../main.c:42: uint8_t millis_oled_last = 0;
	mov	_main_millis_oled_last_10001_211,a
;	../main.c:43: uint8_t millis_throttle_last = 0;
	mov	_main_millis_throttle_last_10001_211,a
;	../main.c:45: uint32_t erpm = 0;
	mov	_main_erpm_10001_211,a
	mov	(_main_erpm_10001_211 + 1),a
	mov	(_main_erpm_10001_211 + 2),a
	mov	(_main_erpm_10001_211 + 3),a
;	../main.c:47: oled_init(); // Initialize OLED display
	push	ar6
	push	ar5
	lcall	_oled_init
	pop	ar5
	pop	ar6
;	../main.c:50: while (!is_armed) // send 0 for 300ms
00101$:
	mov	a,_main_is_armed_10001_211
	jnz	00117$
;	../main.c:52: is_armed = dshot_arm_nonblocking();
	push	ar6
	push	ar5
	lcall	_dshot_arm_nonblocking
	mov	_main_is_armed_10001_211,dpl
	pop	ar5
	pop	ar6
;	../main.c:55: while (1)
	sjmp	00101$
00117$:
;	../main.c:58: millis_now = millis_tick - millis_dshot_last;
	mov	a,_millis_tick
	clr	c
	subb	a,_main_millis_dshot_last_10001_211
	mov	r0,a
;	../main.c:60: if (is_armed && millis_now >= 5) // update every 5ms (200hz)
	mov	a,_main_is_armed_10001_211
	jnz	00185$
	ljmp	00107$
00185$:
	cjne	r0,#0x05,00186$
00186$:
	jnc	00187$
	ljmp	00107$
00187$:
;	../main.c:62: millis_dshot_last = millis_tick;
	mov	_main_millis_dshot_last_10001_211,_millis_tick
;	../main.c:64: if (throttle != last_throttle)
	mov	a,r5
	cjne	a,_main_last_throttle_10001_211,00188$
	mov	a,r6
	cjne	a,(_main_last_throttle_10001_211 + 1),00188$
	sjmp	00105$
00188$:
;	../main.c:67: frame = crc_calc(throttle, TL_BIT); // calculate CRC and append to new frame
	mov	_crc_calc_PARM_2,#0x00
	mov	dpl, r5
	mov	dph, r6
	push	ar6
	push	ar5
	lcall	_crc_calc
	mov	_frame,dpl
	mov	(_frame + 1),dph
	pop	ar5
	pop	ar6
;	../main.c:68: last_throttle = throttle;
	mov	_main_last_throttle_10001_211,r5
	mov	(_main_last_throttle_10001_211 + 1),r6
00105$:
;	../main.c:71: send_dshot_frame(frame);
	mov	dpl, _frame
	mov	dph, (_frame + 1)
	push	ar6
	push	ar5
	lcall	_send_dshot_frame
;	../main.c:74: uint32_t raw21 = dshot_tel_read_raw21();
	lcall	_dshot_tel_read_raw21
	mov	_main_raw21_30002_216,dpl
	mov	(_main_raw21_30002_216 + 1),dph
	mov	(_main_raw21_30002_216 + 2),b
;	../main.c:75: uint32_t gcr20 = (raw21 ^ (raw21 >> 1)) & 0x0FFFFFUL;
	mov	(_main_raw21_30002_216 + 3),a
	clr	c
	rrc	a
	mov	r7,a
	mov	a,(_main_raw21_30002_216 + 2)
	rrc	a
	mov	r4,a
	mov	a,(_main_raw21_30002_216 + 1)
	rrc	a
	mov	r3,a
	mov	a,_main_raw21_30002_216
	rrc	a
	mov	r2,a
	mov	a,_main_raw21_30002_216
	xrl	ar2,a
	mov	a,(_main_raw21_30002_216 + 1)
	xrl	ar3,a
	mov	a,(_main_raw21_30002_216 + 2)
	xrl	ar4,a
	mov	a,(_main_raw21_30002_216 + 3)
	xrl	ar7,a
	anl	ar4,#0x0f
	mov	r7,#0x00
;	../main.c:76: dshot_tel_decode_erpm(gcr20, &erpm);
	mov	_dshot_tel_decode_erpm_PARM_2,#_main_erpm_10001_211
	mov	(_dshot_tel_decode_erpm_PARM_2 + 1),r7
	mov	(_dshot_tel_decode_erpm_PARM_2 + 2),#0x40
	mov	dpl, r2
	mov	dph, r3
	mov	b, r4
	mov	a, r7
	lcall	_dshot_tel_decode_erpm
	pop	ar5
	pop	ar6
	sjmp	00108$
00107$:
;	../main.c:80: send_dshot_frame(crc_calc(0, 0)); // arm/disarm
	mov	_crc_calc_PARM_2,#0x00
	mov	dptr,#0x0000
	push	ar6
	push	ar5
	lcall	_crc_calc
	lcall	_send_dshot_frame
	pop	ar5
	pop	ar6
00108$:
;	../main.c:82: millis_now = millis_tick - millis_throttle_last;
	mov	a,_millis_tick
	clr	c
	subb	a,_main_millis_throttle_last_10001_211
	mov	r7,a
;	../main.c:84: if (millis_now >= 10) // update every 10ms
	cjne	r7,#0x0a,00189$
00189$:
	jc	00113$
;	../main.c:86: millis_throttle_last = millis_tick;
	mov	_main_millis_throttle_last_10001_211,_millis_tick
;	../main.c:87: throttle++;
	inc	r5
	cjne	r5,#0x00,00191$
	inc	r6
00191$:
;	../main.c:88: if (throttle == 2048)
	mov	ar4,r5
	mov	ar7,r6
	cjne	r4,#0x00,00113$
	cjne	r7,#0x08,00113$
;	../main.c:90: throttle = 48; // reset
	mov	r5,#0x30
	mov	r6,#0x00
00113$:
;	../main.c:94: millis_now = millis_tick - millis_oled_last;
	mov	a,_millis_tick
	clr	c
	subb	a,_main_millis_oled_last_10001_211
	mov	r7,a
;	../main.c:95: if (millis_now >= 255)
	cjne	r7,#0xff,00194$
00194$:
	jnc	00195$
	ljmp	00117$
00195$:
;	../main.c:97: millis_oled_last = millis_tick;
	mov	_main_millis_oled_last_10001_211,_millis_tick
;	../main.c:98: sprintf(buf, "RPM = %lu \n", erpm / MOTOR_POLE_PAIRS);
	mov	a,(_main_erpm_10001_211 + 3)
	clr	c
	rrc	a
	mov	r7,a
	mov	a,(_main_erpm_10001_211 + 2)
	rrc	a
	mov	r4,a
	mov	a,(_main_erpm_10001_211 + 1)
	rrc	a
	mov	r3,a
	mov	a,_main_erpm_10001_211
	rrc	a
	mov	r2,a
	push	ar6
	push	ar5
	push	ar2
	push	ar3
	push	ar4
	push	ar7
	mov	a,#___str_0
	push	acc
	mov	a,#(___str_0 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	mov	a,#_buf
	push	acc
	mov	a,#(_buf >> 8)
	push	acc
	clr	a
	push	acc
	lcall	_sprintf
	mov	a,sp
	add	a,#0xf6
	mov	sp,a
;	../main.c:100: oled_clear();
	lcall	_oled_clear
;	../main.c:101: oled_set_cursor(0, 0);
	mov	_oled_set_cursor_PARM_2,#0x00
	mov	dpl, #0x00
	lcall	_oled_set_cursor
;	../main.c:102: oled_put_str((uint8_t *)buf, strlen(buf));
	mov	dptr,#_buf
	mov	b, #0x00
	lcall	_strlen
	mov	_oled_put_str_PARM_2,dpl
	mov	(_oled_put_str_PARM_2 + 1),dph
	mov	dptr,#_buf
	mov	b, #0x00
	lcall	_oled_put_str
	pop	ar5
	pop	ar6
;	../main.c:105: }
	ljmp	00117$
	.area CSEG    (CODE)
	.area CONST   (CODE)
	.area CONST   (CODE)
_gcr_decode_table:
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x09	; 9
	.db #0x0a	; 10
	.db #0x0b	; 11
	.db #0xff	; 255
	.db #0x0d	; 13
	.db #0x0e	; 14
	.db #0x0f	; 15
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x02	; 2
	.db #0x03	; 3
	.db #0xff	; 255
	.db #0x05	; 5
	.db #0x06	; 6
	.db #0x07	; 7
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x08	; 8
	.db #0x01	; 1
	.db #0xff	; 255
	.db #0x04	; 4
	.db #0x0c	; 12
	.db #0xff	; 255
	.area CSEG    (CODE)
	.area CONST   (CODE)
_OLED_FONT:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x5f	; 95
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x00	; 0
	.db #0x14	; 20
	.db #0x7f	; 127
	.db #0x14	; 20
	.db #0x7f	; 127
	.db #0x14	; 20
	.db #0x24	; 36
	.db #0x2a	; 42
	.db #0x7f	; 127
	.db #0x2a	; 42
	.db #0x12	; 18
	.db #0x23	; 35
	.db #0x13	; 19
	.db #0x08	; 8
	.db #0x64	; 100	'd'
	.db #0x62	; 98	'b'
	.db #0x36	; 54	'6'
	.db #0x49	; 73	'I'
	.db #0x55	; 85	'U'
	.db #0x22	; 34
	.db #0x50	; 80	'P'
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x1c	; 28
	.db #0x22	; 34
	.db #0x41	; 65	'A'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x41	; 65	'A'
	.db #0x22	; 34
	.db #0x1c	; 28
	.db #0x00	; 0
	.db #0x14	; 20
	.db #0x08	; 8
	.db #0x3e	; 62
	.db #0x08	; 8
	.db #0x14	; 20
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x3e	; 62
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x60	; 96
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x20	; 32
	.db #0x10	; 16
	.db #0x08	; 8
	.db #0x04	; 4
	.db #0x02	; 2
	.db #0x3e	; 62
	.db #0x51	; 81	'Q'
	.db #0x49	; 73	'I'
	.db #0x45	; 69	'E'
	.db #0x3e	; 62
	.db #0x44	; 68	'D'
	.db #0x42	; 66	'B'
	.db #0x7f	; 127
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x42	; 66	'B'
	.db #0x61	; 97	'a'
	.db #0x51	; 81	'Q'
	.db #0x49	; 73	'I'
	.db #0x46	; 70	'F'
	.db #0x22	; 34
	.db #0x41	; 65	'A'
	.db #0x49	; 73	'I'
	.db #0x49	; 73	'I'
	.db #0x36	; 54	'6'
	.db #0x18	; 24
	.db #0x14	; 20
	.db #0x12	; 18
	.db #0x7f	; 127
	.db #0x10	; 16
	.db #0x2f	; 47
	.db #0x49	; 73	'I'
	.db #0x49	; 73	'I'
	.db #0x49	; 73	'I'
	.db #0x31	; 49	'1'
	.db #0x3e	; 62
	.db #0x49	; 73	'I'
	.db #0x49	; 73	'I'
	.db #0x49	; 73	'I'
	.db #0x32	; 50	'2'
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0x71	; 113	'q'
	.db #0x09	; 9
	.db #0x07	; 7
	.db #0x36	; 54	'6'
	.db #0x49	; 73	'I'
	.db #0x49	; 73	'I'
	.db #0x49	; 73	'I'
	.db #0x36	; 54	'6'
	.db #0x26	; 38
	.db #0x49	; 73	'I'
	.db #0x49	; 73	'I'
	.db #0x49	; 73	'I'
	.db #0x3e	; 62
	.db #0x00	; 0
	.db #0x36	; 54	'6'
	.db #0x36	; 54	'6'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x68	; 104	'h'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x08	; 8
	.db #0x14	; 20
	.db #0x22	; 34
	.db #0x00	; 0
	.db #0x14	; 20
	.db #0x14	; 20
	.db #0x14	; 20
	.db #0x14	; 20
	.db #0x14	; 20
	.db #0x00	; 0
	.db #0x22	; 34
	.db #0x14	; 20
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x51	; 81	'Q'
	.db #0x09	; 9
	.db #0x06	; 6
	.db #0x3e	; 62
	.db #0x41	; 65	'A'
	.db #0x5d	; 93
	.db #0x55	; 85	'U'
	.db #0x5e	; 94
	.db #0x7c	; 124
	.db #0x12	; 18
	.db #0x11	; 17
	.db #0x12	; 18
	.db #0x7c	; 124
	.db #0x7f	; 127
	.db #0x49	; 73	'I'
	.db #0x49	; 73	'I'
	.db #0x49	; 73	'I'
	.db #0x36	; 54	'6'
	.db #0x3e	; 62
	.db #0x41	; 65	'A'
	.db #0x41	; 65	'A'
	.db #0x41	; 65	'A'
	.db #0x22	; 34
	.db #0x7f	; 127
	.db #0x41	; 65	'A'
	.db #0x41	; 65	'A'
	.db #0x22	; 34
	.db #0x1c	; 28
	.db #0x7f	; 127
	.db #0x49	; 73	'I'
	.db #0x49	; 73	'I'
	.db #0x49	; 73	'I'
	.db #0x41	; 65	'A'
	.db #0x7f	; 127
	.db #0x09	; 9
	.db #0x09	; 9
	.db #0x09	; 9
	.db #0x01	; 1
	.db #0x3e	; 62
	.db #0x41	; 65	'A'
	.db #0x49	; 73	'I'
	.db #0x49	; 73	'I'
	.db #0x3a	; 58
	.db #0x7f	; 127
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x7f	; 127
	.db #0x41	; 65	'A'
	.db #0x41	; 65	'A'
	.db #0x7f	; 127
	.db #0x41	; 65	'A'
	.db #0x41	; 65	'A'
	.db #0x20	; 32
	.db #0x40	; 64
	.db #0x41	; 65	'A'
	.db #0x3f	; 63
	.db #0x01	; 1
	.db #0x7f	; 127
	.db #0x08	; 8
	.db #0x14	; 20
	.db #0x22	; 34
	.db #0x41	; 65	'A'
	.db #0x7f	; 127
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x7f	; 127
	.db #0x02	; 2
	.db #0x0c	; 12
	.db #0x02	; 2
	.db #0x7f	; 127
	.db #0x7f	; 127
	.db #0x04	; 4
	.db #0x08	; 8
	.db #0x10	; 16
	.db #0x7f	; 127
	.db #0x3e	; 62
	.db #0x41	; 65	'A'
	.db #0x41	; 65	'A'
	.db #0x41	; 65	'A'
	.db #0x3e	; 62
	.db #0x7f	; 127
	.db #0x09	; 9
	.db #0x09	; 9
	.db #0x09	; 9
	.db #0x06	; 6
	.db #0x3e	; 62
	.db #0x41	; 65	'A'
	.db #0x41	; 65	'A'
	.db #0xc1	; 193
	.db #0xbe	; 190
	.db #0x7f	; 127
	.db #0x09	; 9
	.db #0x19	; 25
	.db #0x29	; 41
	.db #0x46	; 70	'F'
	.db #0x26	; 38
	.db #0x49	; 73	'I'
	.db #0x49	; 73	'I'
	.db #0x49	; 73	'I'
	.db #0x32	; 50	'2'
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x7f	; 127
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x3f	; 63
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x3f	; 63
	.db #0x1f	; 31
	.db #0x20	; 32
	.db #0x40	; 64
	.db #0x20	; 32
	.db #0x1f	; 31
	.db #0x3f	; 63
	.db #0x40	; 64
	.db #0x38	; 56	'8'
	.db #0x40	; 64
	.db #0x3f	; 63
	.db #0x63	; 99	'c'
	.db #0x14	; 20
	.db #0x08	; 8
	.db #0x14	; 20
	.db #0x63	; 99	'c'
	.db #0x07	; 7
	.db #0x08	; 8
	.db #0x70	; 112	'p'
	.db #0x08	; 8
	.db #0x07	; 7
	.db #0x61	; 97	'a'
	.db #0x51	; 81	'Q'
	.db #0x49	; 73	'I'
	.db #0x45	; 69	'E'
	.db #0x43	; 67	'C'
	.db #0x00	; 0
	.db #0x7f	; 127
	.db #0x41	; 65	'A'
	.db #0x41	; 65	'A'
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x04	; 4
	.db #0x08	; 8
	.db #0x10	; 16
	.db #0x20	; 32
	.db #0x00	; 0
	.db #0x41	; 65	'A'
	.db #0x41	; 65	'A'
	.db #0x7f	; 127
	.db #0x00	; 0
	.db #0x08	; 8
	.db #0x04	; 4
	.db #0x02	; 2
	.db #0x04	; 4
	.db #0x08	; 8
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x09	; 9
	.db #0x09	; 9
	.db #0x06	; 6
	.db #0x20	; 32
	.db #0x54	; 84	'T'
	.db #0x54	; 84	'T'
	.db #0x54	; 84	'T'
	.db #0x78	; 120	'x'
	.db #0x7f	; 127
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x28	; 40
	.db #0x38	; 56	'8'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x7f	; 127
	.db #0x38	; 56	'8'
	.db #0x54	; 84	'T'
	.db #0x54	; 84	'T'
	.db #0x54	; 84	'T'
	.db #0x18	; 24
	.db #0x08	; 8
	.db #0xfe	; 254
	.db #0x09	; 9
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x18	; 24
	.db #0xa4	; 164
	.db #0xa4	; 164
	.db #0xa4	; 164
	.db #0x78	; 120	'x'
	.db #0x7f	; 127
	.db #0x04	; 4
	.db #0x04	; 4
	.db #0x04	; 4
	.db #0x78	; 120	'x'
	.db #0x00	; 0
	.db #0x44	; 68	'D'
	.db #0x7d	; 125
	.db #0x40	; 64
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x84	; 132
	.db #0x7d	; 125
	.db #0x00	; 0
	.db #0x41	; 65	'A'
	.db #0x7f	; 127
	.db #0x10	; 16
	.db #0x28	; 40
	.db #0x44	; 68	'D'
	.db #0x00	; 0
	.db #0x41	; 65	'A'
	.db #0x7f	; 127
	.db #0x40	; 64
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x04	; 4
	.db #0x7c	; 124
	.db #0x04	; 4
	.db #0x78	; 120	'x'
	.db #0x7c	; 124
	.db #0x04	; 4
	.db #0x04	; 4
	.db #0x04	; 4
	.db #0x78	; 120	'x'
	.db #0x38	; 56	'8'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x38	; 56	'8'
	.db #0xfc	; 252
	.db #0x24	; 36
	.db #0x24	; 36
	.db #0x24	; 36
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x24	; 36
	.db #0x24	; 36
	.db #0x24	; 36
	.db #0xfc	; 252
	.db #0x7c	; 124
	.db #0x08	; 8
	.db #0x04	; 4
	.db #0x04	; 4
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x54	; 84	'T'
	.db #0x54	; 84	'T'
	.db #0x54	; 84	'T'
	.db #0x20	; 32
	.db #0x04	; 4
	.db #0x3f	; 63
	.db #0x44	; 68	'D'
	.db #0x40	; 64
	.db #0x20	; 32
	.db #0x3c	; 60
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x3c	; 60
	.db #0x1c	; 28
	.db #0x20	; 32
	.db #0x40	; 64
	.db #0x20	; 32
	.db #0x1c	; 28
	.db #0x3c	; 60
	.db #0x40	; 64
	.db #0x30	; 48	'0'
	.db #0x40	; 64
	.db #0x3c	; 60
	.db #0x44	; 68	'D'
	.db #0x28	; 40
	.db #0x10	; 16
	.db #0x28	; 40
	.db #0x44	; 68	'D'
	.db #0x1c	; 28
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x7c	; 124
	.db #0x44	; 68	'D'
	.db #0x64	; 100	'd'
	.db #0x54	; 84	'T'
	.db #0x4c	; 76	'L'
	.db #0x44	; 68	'D'
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x36	; 54	'6'
	.db #0x41	; 65	'A'
	.db #0x41	; 65	'A'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x41	; 65	'A'
	.db #0x41	; 65	'A'
	.db #0x36	; 54	'6'
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x04	; 4
	.db #0x08	; 8
	.db #0x10	; 16
	.db #0x08	; 8
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.area CSEG    (CODE)
	.area CONST   (CODE)
___str_0:
	.ascii "RPM = %lu "
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
	.area XINIT   (CODE)
	.area CABS    (ABS,CODE)
