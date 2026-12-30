                                      1 ;--------------------------------------------------------
                                      2 ; File Created by SDCC : free open source ISO C Compiler
                                      3 ; Version 4.5.0 #15242 (Linux)
                                      4 ;--------------------------------------------------------
                                      5 	.module main
                                      6 	
                                      7 	.optsdcc -mmcs51 --model-small
                                      8 ;--------------------------------------------------------
                                      9 ; Public variables in this module
                                     10 ;--------------------------------------------------------
                                     11 	.globl _crc_calc_PARM_2
                                     12 	.globl _OLED_FONT
                                     13 	.globl _main
                                     14 	.globl _dshot_tel_read_raw21
                                     15 	.globl _crc_decode
                                     16 	.globl _strlen
                                     17 	.globl _sprintf
                                     18 	.globl _EA
                                     19 	.globl _P3_7
                                     20 	.globl _P3_6
                                     21 	.globl _P3_5
                                     22 	.globl _P3_4
                                     23 	.globl _P3_3
                                     24 	.globl _P3_2
                                     25 	.globl _P3_1
                                     26 	.globl _P3_0
                                     27 	.globl _P1_7
                                     28 	.globl _P1_6
                                     29 	.globl _P1_5
                                     30 	.globl _P1_4
                                     31 	.globl _P1_3
                                     32 	.globl _P1_2
                                     33 	.globl _P1_1
                                     34 	.globl _P1_0
                                     35 	.globl _SPI0_STAT
                                     36 	.globl _SPI0_DATA
                                     37 	.globl _SPI0_CTRL
                                     38 	.globl _SPI0_CK_SE
                                     39 	.globl _SPI0_SETUP
                                     40 	.globl _UEP4_1_MOD
                                     41 	.globl _UEP2_3_MOD
                                     42 	.globl _UEP2_T_LEN
                                     43 	.globl _UEP2_CTRL
                                     44 	.globl _UEP2_DMA
                                     45 	.globl _UEP1_T_LEN
                                     46 	.globl _UEP1_CTRL
                                     47 	.globl _UEP1_DMA
                                     48 	.globl _UEP0_T_LEN
                                     49 	.globl _UEP0_CTRL
                                     50 	.globl _UEP0_DMA
                                     51 	.globl _USB_INT_ST
                                     52 	.globl _USB_INT_FG
                                     53 	.globl _USB_CTRL
                                     54 	.globl _USB_INT_EN
                                     55 	.globl _bUSB_RX_LEN
                                     56 	.globl _USB_DEV_AD
                                     57 	.globl _UDEV_CTRL
                                     58 	.globl _SBUF
                                     59 	.globl _SCON
                                     60 	.globl _T2CAP1
                                     61 	.globl _T2CAP1L
                                     62 	.globl _T2CAP1H
                                     63 	.globl _RCAP2
                                     64 	.globl _RCAP2L
                                     65 	.globl _RCAP2H
                                     66 	.globl _T2COUNT
                                     67 	.globl _TL2
                                     68 	.globl _TH2
                                     69 	.globl _T2MOD
                                     70 	.globl _T2CON
                                     71 	.globl _TH1
                                     72 	.globl _TL0
                                     73 	.globl _TH0
                                     74 	.globl _TMOD
                                     75 	.globl _TCON
                                     76 	.globl _P1_DIR_PU
                                     77 	.globl _P1_MOD_OC
                                     78 	.globl _P1
                                     79 	.globl _PCON
                                     80 	.globl _IE_EX
                                     81 	.globl _IE
                                     82 	.globl _CLOCK_CFG
                                     83 	.globl _SAFE_MODE
                                     84 	.globl _buf
                                     85 	.globl _oled_put_str_PARM_2
                                     86 	.globl _oled_set_cursor_PARM_2
                                     87 	.globl _dshot_tel_decode_erpm_PARM_2
                                     88 	.globl _frame
                                     89 	.globl _millis_tick
                                     90 	.globl _timer2_flag
                                     91 	.globl _timer2_Init
                                     92 	.globl _timer2_isr
                                     93 	.globl _timer0_Init
                                     94 	.globl _dshot_tel_decode_erpm
                                     95 	.globl _crc_calc
                                     96 	.globl _send_dshot_frame
                                     97 	.globl _dshot_arm_nonblocking
                                     98 	.globl _i2c_start
                                     99 	.globl _i2c_stop
                                    100 	.globl _i2c_write
                                    101 	.globl _i2c_write32
                                    102 	.globl _oled_cmd
                                    103 	.globl _oled_init
                                    104 	.globl _oled_set_cursor
                                    105 	.globl _oled_clear
                                    106 	.globl _oled_putc
                                    107 	.globl _oled_put_str
                                    108 ;--------------------------------------------------------
                                    109 ; special function registers
                                    110 ;--------------------------------------------------------
                                    111 	.area RSEG    (ABS,DATA)
      000000                        112 	.org 0x0000
                           0000A1   113 _SAFE_MODE	=	0x00a1
                           0000B9   114 _CLOCK_CFG	=	0x00b9
                           0000A8   115 _IE	=	0x00a8
                           0000E8   116 _IE_EX	=	0x00e8
                           000087   117 _PCON	=	0x0087
                           000090   118 _P1	=	0x0090
                           000092   119 _P1_MOD_OC	=	0x0092
                           000093   120 _P1_DIR_PU	=	0x0093
                           000088   121 _TCON	=	0x0088
                           000089   122 _TMOD	=	0x0089
                           00008C   123 _TH0	=	0x008c
                           00008A   124 _TL0	=	0x008a
                           00008D   125 _TH1	=	0x008d
                           0000C8   126 _T2CON	=	0x00c8
                           0000C9   127 _T2MOD	=	0x00c9
                           0000CD   128 _TH2	=	0x00cd
                           0000CC   129 _TL2	=	0x00cc
                           00CDCC   130 _T2COUNT	=	0xcdcc
                           0000CB   131 _RCAP2H	=	0x00cb
                           0000CA   132 _RCAP2L	=	0x00ca
                           00CBCA   133 _RCAP2	=	0xcbca
                           0000CF   134 _T2CAP1H	=	0x00cf
                           0000CE   135 _T2CAP1L	=	0x00ce
                           00CFCE   136 _T2CAP1	=	0xcfce
                           000098   137 _SCON	=	0x0098
                           000099   138 _SBUF	=	0x0099
                           0000D1   139 _UDEV_CTRL	=	0x00d1
                           0000E3   140 _USB_DEV_AD	=	0x00e3
                           0000DB   141 _bUSB_RX_LEN	=	0x00db
                           0000E1   142 _USB_INT_EN	=	0x00e1
                           0000E2   143 _USB_CTRL	=	0x00e2
                           0000D8   144 _USB_INT_FG	=	0x00d8
                           0000D9   145 _USB_INT_ST	=	0x00d9
                           0000EC   146 _UEP0_DMA	=	0x00ec
                           0000DC   147 _UEP0_CTRL	=	0x00dc
                           0000DD   148 _UEP0_T_LEN	=	0x00dd
                           0000EE   149 _UEP1_DMA	=	0x00ee
                           0000D2   150 _UEP1_CTRL	=	0x00d2
                           0000D3   151 _UEP1_T_LEN	=	0x00d3
                           0000E4   152 _UEP2_DMA	=	0x00e4
                           0000D4   153 _UEP2_CTRL	=	0x00d4
                           0000D5   154 _UEP2_T_LEN	=	0x00d5
                           0000EB   155 _UEP2_3_MOD	=	0x00eb
                           0000EA   156 _UEP4_1_MOD	=	0x00ea
                           0000FC   157 _SPI0_SETUP	=	0x00fc
                           0000FB   158 _SPI0_CK_SE	=	0x00fb
                           0000FA   159 _SPI0_CTRL	=	0x00fa
                           0000F9   160 _SPI0_DATA	=	0x00f9
                           0000F8   161 _SPI0_STAT	=	0x00f8
                                    162 ;--------------------------------------------------------
                                    163 ; special function bits
                                    164 ;--------------------------------------------------------
                                    165 	.area RSEG    (ABS,DATA)
      000000                        166 	.org 0x0000
                           000090   167 _P1_0	=	0x0090
                           000091   168 _P1_1	=	0x0091
                           000092   169 _P1_2	=	0x0092
                           000093   170 _P1_3	=	0x0093
                           000094   171 _P1_4	=	0x0094
                           000095   172 _P1_5	=	0x0095
                           000096   173 _P1_6	=	0x0096
                           000097   174 _P1_7	=	0x0097
                           0000B0   175 _P3_0	=	0x00b0
                           0000B1   176 _P3_1	=	0x00b1
                           0000B2   177 _P3_2	=	0x00b2
                           0000B3   178 _P3_3	=	0x00b3
                           0000B4   179 _P3_4	=	0x00b4
                           0000B5   180 _P3_5	=	0x00b5
                           0000B6   181 _P3_6	=	0x00b6
                           0000B7   182 _P3_7	=	0x00b7
                           0000AF   183 _EA	=	0x00af
                                    184 ;--------------------------------------------------------
                                    185 ; overlayable register banks
                                    186 ;--------------------------------------------------------
                                    187 	.area REG_BANK_0	(REL,OVR,DATA)
      000000                        188 	.ds 8
                                    189 ;--------------------------------------------------------
                                    190 ; internal ram data
                                    191 ;--------------------------------------------------------
                                    192 	.area DSEG    (DATA)
      000021                        193 _timer2_flag::
      000021                        194 	.ds 1
      000022                        195 _millis_tick::
      000022                        196 	.ds 1
      000023                        197 _frame::
      000023                        198 	.ds 2
      000025                        199 _dshot_tel_decode_erpm_PARM_2:
      000025                        200 	.ds 3
      000028                        201 _dshot_tel_decode_erpm_gcr20_10000_64:
      000028                        202 	.ds 4
      00002C                        203 _dshot_arm_nonblocking_ticks_10000_175:
      00002C                        204 	.ds 1
      00002D                        205 _dshot_arm_nonblocking_past_time_10000_175:
      00002D                        206 	.ds 1
      00002E                        207 _oled_set_cursor_PARM_2:
      00002E                        208 	.ds 1
      00002F                        209 _oled_put_str_PARM_2:
      00002F                        210 	.ds 2
      000031                        211 _main_is_armed_10001_211:
      000031                        212 	.ds 1
      000032                        213 _main_last_throttle_10001_211:
      000032                        214 	.ds 2
      000034                        215 _main_millis_dshot_last_10001_211:
      000034                        216 	.ds 1
      000035                        217 _main_millis_oled_last_10001_211:
      000035                        218 	.ds 1
      000036                        219 _main_millis_throttle_last_10001_211:
      000036                        220 	.ds 1
      000037                        221 _main_erpm_10001_211:
      000037                        222 	.ds 4
      00003B                        223 _main_raw21_30002_216:
      00003B                        224 	.ds 4
                                    225 ;--------------------------------------------------------
                                    226 ; overlayable items in internal ram
                                    227 ;--------------------------------------------------------
                                    228 	.area	OSEG    (OVR,DATA)
      000010                        229 _crc_calc_PARM_2:
      000010                        230 	.ds 1
                                    231 	.area	OSEG    (OVR,DATA)
                                    232 	.area	OSEG    (OVR,DATA)
                                    233 	.area	OSEG    (OVR,DATA)
      000010                        234 _dshot_tel_read_raw21_b0_10000_130:
      000010                        235 	.ds 1
                                    236 	.area	OSEG    (OVR,DATA)
                                    237 ;--------------------------------------------------------
                                    238 ; Stack segment in internal ram
                                    239 ;--------------------------------------------------------
                                    240 	.area SSEG
      00006A                        241 __start__stack:
      00006A                        242 	.ds	1
                                    243 
                                    244 ;--------------------------------------------------------
                                    245 ; indirectly addressable internal ram data
                                    246 ;--------------------------------------------------------
                                    247 	.area ISEG    (DATA)
                                    248 ;--------------------------------------------------------
                                    249 ; absolute internal ram data
                                    250 ;--------------------------------------------------------
                                    251 	.area IABS    (ABS,DATA)
                                    252 	.area IABS    (ABS,DATA)
                                    253 ;--------------------------------------------------------
                                    254 ; bit data
                                    255 ;--------------------------------------------------------
                                    256 	.area BSEG    (BIT)
      000000                        257 _i2c_write_sloc0_1_0:
      000000                        258 	.ds 1
                                    259 ;--------------------------------------------------------
                                    260 ; paged external ram data
                                    261 ;--------------------------------------------------------
                                    262 	.area PSEG    (PAG,XDATA)
                                    263 ;--------------------------------------------------------
                                    264 ; uninitialized external ram data
                                    265 ;--------------------------------------------------------
                                    266 	.area XSEG    (XDATA)
      000001                        267 _buf::
      000001                        268 	.ds 32
                                    269 ;--------------------------------------------------------
                                    270 ; absolute external ram data
                                    271 ;--------------------------------------------------------
                                    272 	.area XABS    (ABS,XDATA)
                                    273 ;--------------------------------------------------------
                                    274 ; initialized external ram data
                                    275 ;--------------------------------------------------------
                                    276 	.area XISEG   (XDATA)
                                    277 	.area HOME    (CODE)
                                    278 	.area GSINIT0 (CODE)
                                    279 	.area GSINIT1 (CODE)
                                    280 	.area GSINIT2 (CODE)
                                    281 	.area GSINIT3 (CODE)
                                    282 	.area GSINIT4 (CODE)
                                    283 	.area GSINIT5 (CODE)
                                    284 	.area GSINIT  (CODE)
                                    285 	.area GSFINAL (CODE)
                                    286 	.area CSEG    (CODE)
                                    287 ;--------------------------------------------------------
                                    288 ; interrupt vector
                                    289 ;--------------------------------------------------------
                                    290 	.area HOME    (CODE)
      000000                        291 __interrupt_vect:
      000000 02 00 74         [24]  292 	ljmp	__sdcc_gsinit_startup
      000003 32               [24]  293 	reti
      000004                        294 	.ds	7
      00000B 32               [24]  295 	reti
      00000C                        296 	.ds	7
      000013 32               [24]  297 	reti
      000014                        298 	.ds	7
      00001B 32               [24]  299 	reti
      00001C                        300 	.ds	7
      000023 32               [24]  301 	reti
      000024                        302 	.ds	7
      00002B 02 00 F8         [24]  303 	ljmp	_timer2_isr
                                    304 ; restartable atomic support routines
      00002E                        305 	.ds	2
      000030                        306 sdcc_atomic_exchange_rollback_start::
      000030 00               [12]  307 	nop
      000031 00               [12]  308 	nop
      000032                        309 sdcc_atomic_exchange_pdata_impl:
      000032 E2               [24]  310 	movx	a, @r0
      000033 FB               [12]  311 	mov	r3, a
      000034 EA               [12]  312 	mov	a, r2
      000035 F2               [24]  313 	movx	@r0, a
      000036 80 2C            [24]  314 	sjmp	sdcc_atomic_exchange_exit
      000038 00               [12]  315 	nop
      000039 00               [12]  316 	nop
      00003A                        317 sdcc_atomic_exchange_xdata_impl:
      00003A E0               [24]  318 	movx	a, @dptr
      00003B FB               [12]  319 	mov	r3, a
      00003C EA               [12]  320 	mov	a, r2
      00003D F0               [24]  321 	movx	@dptr, a
      00003E 80 24            [24]  322 	sjmp	sdcc_atomic_exchange_exit
      000040                        323 sdcc_atomic_compare_exchange_idata_impl:
      000040 E6               [12]  324 	mov	a, @r0
      000041 B5 02 02         [24]  325 	cjne	a, ar2, .+#5
      000044 EB               [12]  326 	mov	a, r3
      000045 F6               [12]  327 	mov	@r0, a
      000046 22               [24]  328 	ret
      000047 00               [12]  329 	nop
      000048                        330 sdcc_atomic_compare_exchange_pdata_impl:
      000048 E2               [24]  331 	movx	a, @r0
      000049 B5 02 02         [24]  332 	cjne	a, ar2, .+#5
      00004C EB               [12]  333 	mov	a, r3
      00004D F2               [24]  334 	movx	@r0, a
      00004E 22               [24]  335 	ret
      00004F 00               [12]  336 	nop
      000050                        337 sdcc_atomic_compare_exchange_xdata_impl:
      000050 E0               [24]  338 	movx	a, @dptr
      000051 B5 02 02         [24]  339 	cjne	a, ar2, .+#5
      000054 EB               [12]  340 	mov	a, r3
      000055 F0               [24]  341 	movx	@dptr, a
      000056 22               [24]  342 	ret
      000057                        343 sdcc_atomic_exchange_rollback_end::
                                    344 
      000057                        345 sdcc_atomic_exchange_gptr_impl::
      000057 30 F6 E0         [24]  346 	jnb	b.6, sdcc_atomic_exchange_xdata_impl
      00005A A8 82            [24]  347 	mov	r0, dpl
      00005C 20 F5 D3         [24]  348 	jb	b.5, sdcc_atomic_exchange_pdata_impl
      00005F                        349 sdcc_atomic_exchange_idata_impl:
      00005F EA               [12]  350 	mov	a, r2
      000060 C6               [12]  351 	xch	a, @r0
      000061 F5 82            [12]  352 	mov	dpl, a
      000063 22               [24]  353 	ret
      000064                        354 sdcc_atomic_exchange_exit:
      000064 8B 82            [24]  355 	mov	dpl, r3
      000066 22               [24]  356 	ret
      000067                        357 sdcc_atomic_compare_exchange_gptr_impl::
      000067 30 F6 E6         [24]  358 	jnb	b.6, sdcc_atomic_compare_exchange_xdata_impl
      00006A A8 82            [24]  359 	mov	r0, dpl
      00006C 20 F5 D9         [24]  360 	jb	b.5, sdcc_atomic_compare_exchange_pdata_impl
      00006F 80 CF            [24]  361 	sjmp	sdcc_atomic_compare_exchange_idata_impl
                                    362 ;--------------------------------------------------------
                                    363 ; global & static initialisations
                                    364 ;--------------------------------------------------------
                                    365 	.area HOME    (CODE)
                                    366 	.area GSINIT  (CODE)
                                    367 	.area GSFINAL (CODE)
                                    368 	.area GSINIT  (CODE)
                                    369 	.globl __sdcc_gsinit_startup
                                    370 	.globl __sdcc_program_startup
                                    371 	.globl __start__stack
                                    372 	.globl __mcs51_genXINIT
                                    373 	.globl __mcs51_genXRAMCLEAR
                                    374 	.globl __mcs51_genRAMCLEAR
                                    375 ;------------------------------------------------------------
                                    376 ;Allocation info for local variables in function 'dshot_arm_nonblocking'
                                    377 ;------------------------------------------------------------
                                    378 ;ticks         Allocated with name '_dshot_arm_nonblocking_ticks_10000_175'
                                    379 ;past_time     Allocated with name '_dshot_arm_nonblocking_past_time_10000_175'
                                    380 ;time_now      Allocated to registers r7 
                                    381 ;frame         Allocated to registers r5 r6 
                                    382 ;------------------------------------------------------------
                                    383 ;	../dshot.c:189: static uint8_t ticks = 0; // declare static ticks for tracking
      0000CD 75 2C 00         [24]  384 	mov	_dshot_arm_nonblocking_ticks_10000_175,#0x00
                                    385 ;	../dshot.c:191: static uint8_t past_time = 0;
      0000D0 75 2D 00         [24]  386 	mov	_dshot_arm_nonblocking_past_time_10000_175,#0x00
                                    387 ;	../timer.c:4: volatile uint8_t timer2_flag = 0;
      0000D3 75 21 00         [24]  388 	mov	_timer2_flag,#0x00
                                    389 ;	../timer.c:5: volatile uint8_t millis_tick = 0;
      0000D6 75 22 00         [24]  390 	mov	_millis_tick,#0x00
                                    391 	.area GSFINAL (CODE)
      0000D9 02 00 71         [24]  392 	ljmp	__sdcc_program_startup
                                    393 ;--------------------------------------------------------
                                    394 ; Home
                                    395 ;--------------------------------------------------------
                                    396 	.area HOME    (CODE)
                                    397 	.area HOME    (CODE)
      000071                        398 __sdcc_program_startup:
      000071 02 15 10         [24]  399 	ljmp	_main
                                    400 ;	return from main will return to caller
                                    401 ;--------------------------------------------------------
                                    402 ; code
                                    403 ;--------------------------------------------------------
                                    404 	.area CSEG    (CODE)
                                    405 ;------------------------------------------------------------
                                    406 ;Allocation info for local variables in function 'timer2_Init'
                                    407 ;------------------------------------------------------------
                                    408 ;	../timer.c:7: void timer2_Init(void)
                                    409 ;	-----------------------------------------
                                    410 ;	 function timer2_Init
                                    411 ;	-----------------------------------------
      0000DC                        412 _timer2_Init:
                           000007   413 	ar7 = 0x07
                           000006   414 	ar6 = 0x06
                           000005   415 	ar5 = 0x05
                           000004   416 	ar4 = 0x04
                           000003   417 	ar3 = 0x03
                           000002   418 	ar2 = 0x02
                           000001   419 	ar1 = 0x01
                           000000   420 	ar0 = 0x00
                                    421 ;	../timer.c:9: T2CON &= ~(RCLK | TCLK); // clear bits to select non-serial port baud rate generator mode.
      0000DC 53 C8 CF         [24]  422 	anl	_T2CON,#0xcf
                                    423 ;	../timer.c:10: T2CON &= ~(C_T2);        // clear to select internal clock
      0000DF 53 C8 FD         [24]  424 	anl	_T2CON,#0xfd
                                    425 ;	../timer.c:11: T2MOD &= ~(bT2_CLK);     // Timer2 clock is Fsys/12
      0000E2 53 C9 BF         [24]  426 	anl	_T2MOD,#0xbf
                                    427 ;	../timer.c:12: T2CON &= ~(CP_RL2);      // clear to select 16-bit reload timer/counter function of Timer2.
      0000E5 53 C8 FE         [24]  428 	anl	_T2CON,#0xfe
                                    429 ;	../timer.c:13: RCAP2 = T2_Value;        // (reload value) 23.1Mhz/12 = 1.925Mhz, For 200HZ (1.925Mhz/200)=9625 and 65535-9625 = 55910
      0000E8 75 CA 7A         [24]  430 	mov	((_RCAP2 >> 0) & 0xFF),#0x7a
      0000EB 75 CB F8         [24]  431 	mov	((_RCAP2 >> 8) & 0xFF),#0xf8
                                    432 ;	../timer.c:14: T2COUNT = T2_Value;      // Initialize with same value as reload value
      0000EE 75 CC 7A         [24]  433 	mov	((_T2COUNT >> 0) & 0xFF),#0x7a
      0000F1 75 CD F8         [24]  434 	mov	((_T2COUNT >> 8) & 0xFF),#0xf8
                                    435 ;	../timer.c:15: T2CON |= TR2;            // Initialize timer2
      0000F4 43 C8 04         [24]  436 	orl	_T2CON,#0x04
                                    437 ;	../timer.c:16: }
      0000F7 22               [24]  438 	ret
                                    439 ;------------------------------------------------------------
                                    440 ;Allocation info for local variables in function 'timer2_isr'
                                    441 ;------------------------------------------------------------
                                    442 ;	../timer.c:18: void timer2_isr(void) __interrupt(5)
                                    443 ;	-----------------------------------------
                                    444 ;	 function timer2_isr
                                    445 ;	-----------------------------------------
      0000F8                        446 _timer2_isr:
      0000F8 C0 E0            [24]  447 	push	acc
                                    448 ;	../timer.c:20: T2CON &= ~TF2_CAP1F;
      0000FA 53 C8 7F         [24]  449 	anl	_T2CON,#0x7f
                                    450 ;	../timer.c:22: P1 ^= 0x02;
      0000FD 63 90 02         [24]  451 	xrl	_P1,#0x02
                                    452 ;	../timer.c:23: millis_tick++;
      000100 E5 22            [12]  453 	mov	a,_millis_tick
      000102 04               [12]  454 	inc	a
      000103 F5 22            [12]  455 	mov	_millis_tick,a
                                    456 ;	../timer.c:25: }
      000105 D0 E0            [24]  457 	pop	acc
      000107 32               [24]  458 	reti
                                    459 ;	eliminated unneeded mov psw,# (no regs used in bank)
                                    460 ;	eliminated unneeded push/pop not_psw
                                    461 ;	eliminated unneeded push/pop dpl
                                    462 ;	eliminated unneeded push/pop dph
                                    463 ;	eliminated unneeded push/pop b
                                    464 ;------------------------------------------------------------
                                    465 ;Allocation info for local variables in function 'timer0_Init'
                                    466 ;------------------------------------------------------------
                                    467 ;	../timer.c:27: void timer0_Init(void) // timer0 with auto-reload
                                    468 ;	-----------------------------------------
                                    469 ;	 function timer0_Init
                                    470 ;	-----------------------------------------
      000108                        471 _timer0_Init:
                                    472 ;	../timer.c:29: TMOD |= bT0_M1;              // set 8-bit auto-reload.
      000108 43 89 02         [24]  473 	orl	_TMOD,#0x02
                                    474 ;	../timer.c:30: TH0 = 0x00;                  // reload value set to 0
      00010B 75 8C 00         [24]  475 	mov	_TH0,#0x00
                                    476 ;	../timer.c:31: T2MOD |= bTMR_CLK | bT0_CLK; // set timer clock to Fsys
      00010E 43 C9 90         [24]  477 	orl	_T2MOD,#0x90
                                    478 ;	../timer.c:32: TCON |= TR0;                 // enable Timer 0
      000111 43 88 10         [24]  479 	orl	_TCON,#0x10
                                    480 ;	../timer.c:33: }
      000114 22               [24]  481 	ret
                                    482 ;------------------------------------------------------------
                                    483 ;Allocation info for local variables in function 'dshot_tel_decode_erpm'
                                    484 ;------------------------------------------------------------
                                    485 ;erpm_out      Allocated with name '_dshot_tel_decode_erpm_PARM_2'
                                    486 ;gcr20         Allocated with name '_dshot_tel_decode_erpm_gcr20_10000_64'
                                    487 ;decoded       Allocated to registers r2 r3 
                                    488 ;i             Allocated to registers r1 
                                    489 ;sym           Allocated to registers 
                                    490 ;nibble        Allocated to registers r7 
                                    491 ;payload       Allocated to registers r6 r7 
                                    492 ;crc           Allocated to registers r2 
                                    493 ;calc_crc      Allocated to registers r3 
                                    494 ;period_us     Allocated to registers r6 r7 
                                    495 ;------------------------------------------------------------
                                    496 ;	../dshot.c:45: uint16_t dshot_tel_decode_erpm(uint32_t gcr20, uint32_t *erpm_out)
                                    497 ;	-----------------------------------------
                                    498 ;	 function dshot_tel_decode_erpm
                                    499 ;	-----------------------------------------
      000115                        500 _dshot_tel_decode_erpm:
      000115 85 82 28         [24]  501 	mov	_dshot_tel_decode_erpm_gcr20_10000_64,dpl
      000118 85 83 29         [24]  502 	mov	(_dshot_tel_decode_erpm_gcr20_10000_64 + 1),dph
      00011B 85 F0 2A         [24]  503 	mov	(_dshot_tel_decode_erpm_gcr20_10000_64 + 2),b
      00011E F5 2B            [12]  504 	mov	(_dshot_tel_decode_erpm_gcr20_10000_64 + 3),a
                                    505 ;	../dshot.c:47: uint16_t decoded = 0;
      000120 7A 00            [12]  506 	mov	r2,#0x00
      000122 7B 00            [12]  507 	mov	r3,#0x00
                                    508 ;	../dshot.c:51: for (i = 0; i < 4; i++)
      000124 79 00            [12]  509 	mov	r1,#0x00
      000126 78 00            [12]  510 	mov	r0,#0x00
      000128                        511 00110$:
                                    512 ;	../dshot.c:53: uint8_t sym = (uint8_t)((gcr20 >> (15 - (i * 5))) & 0x1F);
      000128 E8               [12]  513 	mov	a,r0
      000129 75 F0 05         [24]  514 	mov	b,#0x05
      00012C A4               [48]  515 	mul	ab
      00012D D3               [12]  516 	setb	c
      00012E 94 0F            [12]  517 	subb	a,#0x0f
      000130 F4               [12]  518 	cpl	a
      000131 F5 F0            [12]  519 	mov	b, a
      000133 05 F0            [12]  520 	inc	b
      000135 AF 28            [24]  521 	mov	r7,_dshot_tel_decode_erpm_gcr20_10000_64
      000137 AE 29            [24]  522 	mov	r6,(_dshot_tel_decode_erpm_gcr20_10000_64 + 1)
      000139 AD 2A            [24]  523 	mov	r5,(_dshot_tel_decode_erpm_gcr20_10000_64 + 2)
      00013B AC 2B            [24]  524 	mov	r4,(_dshot_tel_decode_erpm_gcr20_10000_64 + 3)
      00013D 80 0D            [24]  525 	sjmp	00151$
      00013F                        526 00150$:
      00013F C3               [12]  527 	clr	c
      000140 EC               [12]  528 	mov	a,r4
      000141 13               [12]  529 	rrc	a
      000142 FC               [12]  530 	mov	r4,a
      000143 ED               [12]  531 	mov	a,r5
      000144 13               [12]  532 	rrc	a
      000145 FD               [12]  533 	mov	r5,a
      000146 EE               [12]  534 	mov	a,r6
      000147 13               [12]  535 	rrc	a
      000148 FE               [12]  536 	mov	r6,a
      000149 EF               [12]  537 	mov	a,r7
      00014A 13               [12]  538 	rrc	a
      00014B FF               [12]  539 	mov	r7,a
      00014C                        540 00151$:
      00014C D5 F0 F0         [24]  541 	djnz	b,00150$
      00014F 74 1F            [12]  542 	mov	a,#0x1f
      000151 5F               [12]  543 	anl	a,r7
                                    544 ;	../dshot.c:54: uint8_t nibble = gcr_decode_table[sym];
      000152 90 1F A3         [24]  545 	mov	dptr,#_gcr_decode_table
      000155 93               [24]  546 	movc	a,@a+dptr
      000156 FF               [12]  547 	mov	r7,a
                                    548 ;	../dshot.c:55: if (nibble == 0xFF)
      000157 BF FF 0B         [24]  549 	cjne	r7,#0xff,00102$
                                    550 ;	../dshot.c:57: return 0xE0 | i; // Invalid GCR symbol (bad read / noise)
      00015A 74 E0            [12]  551 	mov	a,#0xe0
      00015C 49               [12]  552 	orl	a,r1
      00015D FE               [12]  553 	mov	r6,a
      00015E 7D 00            [12]  554 	mov	r5,#0x00
      000160 8E 82            [24]  555 	mov	dpl, r6
      000162 8D 83            [24]  556 	mov	dph, r5
      000164 22               [24]  557 	ret
      000165                        558 00102$:
                                    559 ;	../dshot.c:59: decoded = (decoded << 4) | nibble;
      000165 8A 05            [24]  560 	mov	ar5,r2
      000167 EB               [12]  561 	mov	a,r3
      000168 C4               [12]  562 	swap	a
      000169 54 F0            [12]  563 	anl	a,#0xf0
      00016B CD               [12]  564 	xch	a,r5
      00016C C4               [12]  565 	swap	a
      00016D CD               [12]  566 	xch	a,r5
      00016E 6D               [12]  567 	xrl	a,r5
      00016F CD               [12]  568 	xch	a,r5
      000170 54 F0            [12]  569 	anl	a,#0xf0
      000172 CD               [12]  570 	xch	a,r5
      000173 6D               [12]  571 	xrl	a,r5
      000174 FE               [12]  572 	mov	r6,a
      000175 7C 00            [12]  573 	mov	r4,#0x00
      000177 EF               [12]  574 	mov	a,r7
      000178 4D               [12]  575 	orl	a,r5
      000179 FA               [12]  576 	mov	r2,a
      00017A EC               [12]  577 	mov	a,r4
      00017B 4E               [12]  578 	orl	a,r6
      00017C FB               [12]  579 	mov	r3,a
                                    580 ;	../dshot.c:51: for (i = 0; i < 4; i++)
      00017D 08               [12]  581 	inc	r0
      00017E 88 01            [24]  582 	mov	ar1,r0
      000180 B8 04 00         [24]  583 	cjne	r0,#0x04,00154$
      000183                        584 00154$:
      000183 40 A3            [24]  585 	jc	00110$
                                    586 ;	../dshot.c:63: uint16_t payload = decoded >> 4; // 12 bits: eeemmmmmmmmm
      000185 8A 06            [24]  587 	mov	ar6,r2
      000187 EB               [12]  588 	mov	a,r3
      000188 C4               [12]  589 	swap	a
      000189 CE               [12]  590 	xch	a,r6
      00018A C4               [12]  591 	swap	a
      00018B 54 0F            [12]  592 	anl	a,#0x0f
      00018D 6E               [12]  593 	xrl	a,r6
      00018E CE               [12]  594 	xch	a,r6
      00018F 54 0F            [12]  595 	anl	a,#0x0f
      000191 CE               [12]  596 	xch	a,r6
      000192 6E               [12]  597 	xrl	a,r6
      000193 CE               [12]  598 	xch	a,r6
      000194 FF               [12]  599 	mov	r7,a
                                    600 ;	../dshot.c:64: uint8_t crc = decoded & 0x0F;
      000195 53 02 0F         [24]  601 	anl	ar2,#0x0f
                                    602 ;	../dshot.c:65: uint8_t calc_crc = (~(payload ^ (payload >> 4) ^ (payload >> 8))) & 0x0F;
      000198 8E 04            [24]  603 	mov	ar4,r6
      00019A EF               [12]  604 	mov	a,r7
      00019B C4               [12]  605 	swap	a
      00019C CC               [12]  606 	xch	a,r4
      00019D C4               [12]  607 	swap	a
      00019E 54 0F            [12]  608 	anl	a,#0x0f
      0001A0 6C               [12]  609 	xrl	a,r4
      0001A1 CC               [12]  610 	xch	a,r4
      0001A2 54 0F            [12]  611 	anl	a,#0x0f
      0001A4 CC               [12]  612 	xch	a,r4
      0001A5 6C               [12]  613 	xrl	a,r4
      0001A6 CC               [12]  614 	xch	a,r4
      0001A7 8E 03            [24]  615 	mov	ar3,r6
      0001A9 EC               [12]  616 	mov	a,r4
      0001AA 62 03            [12]  617 	xrl	ar3,a
      0001AC 8F 05            [24]  618 	mov	ar5,r7
      0001AE ED               [12]  619 	mov	a,r5
      0001AF 62 03            [12]  620 	xrl	ar3,a
      0001B1 EB               [12]  621 	mov	a,r3
      0001B2 F4               [12]  622 	cpl	a
      0001B3 FB               [12]  623 	mov	r3,a
      0001B4 53 03 0F         [24]  624 	anl	ar3,#0x0f
                                    625 ;	../dshot.c:67: if (crc != calc_crc)
      0001B7 EA               [12]  626 	mov	a,r2
      0001B8 B5 03 02         [24]  627 	cjne	a,ar3,00156$
      0001BB 80 04            [24]  628 	sjmp	00105$
      0001BD                        629 00156$:
                                    630 ;	../dshot.c:69: return 0xE4; // CRC mismatch
      0001BD 90 00 E4         [24]  631 	mov	dptr,#0x00e4
      0001C0 22               [24]  632 	ret
      0001C1                        633 00105$:
                                    634 ;	../dshot.c:73: if (payload == 0x0FFF)
      0001C1 8E 04            [24]  635 	mov	ar4,r6
      0001C3 8F 05            [24]  636 	mov	ar5,r7
      0001C5 BC FF 23         [24]  637 	cjne	r4,#0xff,00107$
      0001C8 BD 0F 20         [24]  638 	cjne	r5,#0x0f,00107$
                                    639 ;	../dshot.c:75: *erpm_out = 0;
      0001CB A9 25            [24]  640 	mov	r1,_dshot_tel_decode_erpm_PARM_2
      0001CD AA 26            [24]  641 	mov	r2,(_dshot_tel_decode_erpm_PARM_2 + 1)
      0001CF AB 27            [24]  642 	mov	r3,(_dshot_tel_decode_erpm_PARM_2 + 2)
      0001D1 89 82            [24]  643 	mov	dpl,r1
      0001D3 8A 83            [24]  644 	mov	dph,r2
      0001D5 8B F0            [24]  645 	mov	b,r3
      0001D7 E4               [12]  646 	clr	a
      0001D8 12 17 10         [24]  647 	lcall	__gptrput
      0001DB A3               [24]  648 	inc	dptr
      0001DC 12 17 10         [24]  649 	lcall	__gptrput
      0001DF A3               [24]  650 	inc	dptr
      0001E0 12 17 10         [24]  651 	lcall	__gptrput
      0001E3 A3               [24]  652 	inc	dptr
      0001E4 12 17 10         [24]  653 	lcall	__gptrput
                                    654 ;	../dshot.c:76: return 1;
      0001E7 90 00 01         [24]  655 	mov	dptr,#0x0001
      0001EA 22               [24]  656 	ret
      0001EB                        657 00107$:
                                    658 ;	../dshot.c:80: uint16_t period_us = (payload & 0x01FF) << ((payload >> 9) & 0x07);
      0001EB 53 05 01         [24]  659 	anl	ar5,#0x01
      0001EE EF               [12]  660 	mov	a,r7
      0001EF C3               [12]  661 	clr	c
      0001F0 13               [12]  662 	rrc	a
      0001F1 FE               [12]  663 	mov	r6,a
      0001F2 53 06 07         [24]  664 	anl	ar6,#0x07
      0001F5 8E F0            [24]  665 	mov	b,r6
      0001F7 05 F0            [12]  666 	inc	b
      0001F9 80 06            [24]  667 	sjmp	00160$
      0001FB                        668 00159$:
      0001FB EC               [12]  669 	mov	a,r4
      0001FC 2C               [12]  670 	add	a,r4
      0001FD FC               [12]  671 	mov	r4,a
      0001FE ED               [12]  672 	mov	a,r5
      0001FF 33               [12]  673 	rlc	a
      000200 FD               [12]  674 	mov	r5,a
      000201                        675 00160$:
      000201 D5 F0 F7         [24]  676 	djnz	b,00159$
      000204 8C 06            [24]  677 	mov	ar6,r4
      000206 8D 07            [24]  678 	mov	ar7,r5
                                    679 ;	../dshot.c:81: if (period_us == 0)
      000208 EC               [12]  680 	mov	a,r4
      000209 4D               [12]  681 	orl	a,r5
      00020A 70 20            [24]  682 	jnz	00109$
                                    683 ;	../dshot.c:83: *erpm_out = 0;
      00020C AB 25            [24]  684 	mov	r3,_dshot_tel_decode_erpm_PARM_2
      00020E AC 26            [24]  685 	mov	r4,(_dshot_tel_decode_erpm_PARM_2 + 1)
      000210 AD 27            [24]  686 	mov	r5,(_dshot_tel_decode_erpm_PARM_2 + 2)
      000212 8B 82            [24]  687 	mov	dpl,r3
      000214 8C 83            [24]  688 	mov	dph,r4
      000216 8D F0            [24]  689 	mov	b,r5
      000218 E4               [12]  690 	clr	a
      000219 12 17 10         [24]  691 	lcall	__gptrput
      00021C A3               [24]  692 	inc	dptr
      00021D 12 17 10         [24]  693 	lcall	__gptrput
      000220 A3               [24]  694 	inc	dptr
      000221 12 17 10         [24]  695 	lcall	__gptrput
      000224 A3               [24]  696 	inc	dptr
      000225 12 17 10         [24]  697 	lcall	__gptrput
                                    698 ;	../dshot.c:84: return 0;
      000228 90 00 00         [24]  699 	mov	dptr,#0x0000
      00022B 22               [24]  700 	ret
      00022C                        701 00109$:
                                    702 ;	../dshot.c:89: *erpm_out = (60000000UL / period_us); // returns eRPM / 100
      00022C AB 25            [24]  703 	mov	r3,_dshot_tel_decode_erpm_PARM_2
      00022E AC 26            [24]  704 	mov	r4,(_dshot_tel_decode_erpm_PARM_2 + 1)
      000230 AD 27            [24]  705 	mov	r5,(_dshot_tel_decode_erpm_PARM_2 + 2)
      000232 8E 10            [24]  706 	mov	__divulong_PARM_2,r6
      000234 8F 11            [24]  707 	mov	(__divulong_PARM_2 + 1),r7
      000236 75 12 00         [24]  708 	mov	(__divulong_PARM_2 + 2),#0x00
      000239 75 13 00         [24]  709 	mov	(__divulong_PARM_2 + 3),#0x00
      00023C 90 87 00         [24]  710 	mov	dptr,#0x8700
      00023F 75 F0 93         [24]  711 	mov	b, #0x93
      000242 74 03            [12]  712 	mov	a, #0x03
      000244 C0 05            [24]  713 	push	ar5
      000246 C0 04            [24]  714 	push	ar4
      000248 C0 03            [24]  715 	push	ar3
      00024A 12 16 AB         [24]  716 	lcall	__divulong
      00024D A9 82            [24]  717 	mov	r1, dpl
      00024F AA 83            [24]  718 	mov	r2, dph
      000251 AE F0            [24]  719 	mov	r6, b
      000253 FF               [12]  720 	mov	r7, a
      000254 D0 03            [24]  721 	pop	ar3
      000256 D0 04            [24]  722 	pop	ar4
      000258 D0 05            [24]  723 	pop	ar5
      00025A 8B 82            [24]  724 	mov	dpl,r3
      00025C 8C 83            [24]  725 	mov	dph,r4
      00025E 8D F0            [24]  726 	mov	b,r5
      000260 E9               [12]  727 	mov	a,r1
      000261 12 17 10         [24]  728 	lcall	__gptrput
      000264 A3               [24]  729 	inc	dptr
      000265 EA               [12]  730 	mov	a,r2
      000266 12 17 10         [24]  731 	lcall	__gptrput
      000269 A3               [24]  732 	inc	dptr
      00026A EE               [12]  733 	mov	a,r6
      00026B 12 17 10         [24]  734 	lcall	__gptrput
      00026E A3               [24]  735 	inc	dptr
      00026F EF               [12]  736 	mov	a,r7
      000270 12 17 10         [24]  737 	lcall	__gptrput
                                    738 ;	../dshot.c:90: return 1;
      000273 90 00 01         [24]  739 	mov	dptr,#0x0001
                                    740 ;	../dshot.c:91: }
      000276 22               [24]  741 	ret
                                    742 ;------------------------------------------------------------
                                    743 ;Allocation info for local variables in function 'crc_calc'
                                    744 ;------------------------------------------------------------
                                    745 ;request_telemetry Allocated with name '_crc_calc_PARM_2'
                                    746 ;throttle      Allocated to registers r6 r7 
                                    747 ;frame         Allocated to registers r4 r5 
                                    748 ;crc           Allocated to registers r6 r7 
                                    749 ;------------------------------------------------------------
                                    750 ;	../dshot.c:94: uint16_t crc_calc(uint16_t throttle, uint8_t request_telemetry)
                                    751 ;	-----------------------------------------
                                    752 ;	 function crc_calc
                                    753 ;	-----------------------------------------
      000277                        754 _crc_calc:
      000277 AE 82            [24]  755 	mov	r6, dpl
      000279 AF 83            [24]  756 	mov	r7, dph
                                    757 ;	../dshot.c:96: uint16_t frame = (throttle << 1) | (request_telemetry ? 1 : 0); // append telemetry bit
      00027B EE               [12]  758 	mov	a,r6
      00027C 2E               [12]  759 	add	a,r6
      00027D FE               [12]  760 	mov	r6,a
      00027E EF               [12]  761 	mov	a,r7
      00027F 33               [12]  762 	rlc	a
      000280 FF               [12]  763 	mov	r7,a
      000281 E5 10            [12]  764 	mov	a,_crc_calc_PARM_2
      000283 60 06            [24]  765 	jz	00103$
      000285 7C 01            [12]  766 	mov	r4,#0x01
      000287 7D 00            [12]  767 	mov	r5,#0x00
      000289 80 04            [24]  768 	sjmp	00104$
      00028B                        769 00103$:
      00028B 7C 00            [12]  770 	mov	r4,#0x00
      00028D 7D 00            [12]  771 	mov	r5,#0x00
      00028F                        772 00104$:
      00028F EE               [12]  773 	mov	a,r6
      000290 42 04            [12]  774 	orl	ar4,a
      000292 EF               [12]  775 	mov	a,r7
      000293 42 05            [12]  776 	orl	ar5,a
                                    777 ;	../dshot.c:98: uint16_t crc = (~(frame ^ (frame >> 4) ^ (frame >> 8))) & 0x0F; // shift the frame right by 4 and 8 and XOR to get checksum. then mask the garbage bits preserving the 4 bit crc lsb
      000295 8C 06            [24]  778 	mov	ar6,r4
      000297 ED               [12]  779 	mov	a,r5
      000298 C4               [12]  780 	swap	a
      000299 CE               [12]  781 	xch	a,r6
      00029A C4               [12]  782 	swap	a
      00029B 54 0F            [12]  783 	anl	a,#0x0f
      00029D 6E               [12]  784 	xrl	a,r6
      00029E CE               [12]  785 	xch	a,r6
      00029F 54 0F            [12]  786 	anl	a,#0x0f
      0002A1 CE               [12]  787 	xch	a,r6
      0002A2 6E               [12]  788 	xrl	a,r6
      0002A3 CE               [12]  789 	xch	a,r6
      0002A4 FF               [12]  790 	mov	r7,a
      0002A5 EC               [12]  791 	mov	a,r4
      0002A6 62 06            [12]  792 	xrl	ar6,a
      0002A8 ED               [12]  793 	mov	a,r5
      0002A9 62 07            [12]  794 	xrl	ar7,a
      0002AB 8D 02            [24]  795 	mov	ar2,r5
      0002AD 7B 00            [12]  796 	mov	r3,#0x00
      0002AF EA               [12]  797 	mov	a,r2
      0002B0 62 06            [12]  798 	xrl	ar6,a
      0002B2 EB               [12]  799 	mov	a,r3
      0002B3 62 07            [12]  800 	xrl	ar7,a
      0002B5 EE               [12]  801 	mov	a,r6
      0002B6 F4               [12]  802 	cpl	a
      0002B7 FE               [12]  803 	mov	r6,a
      0002B8 EF               [12]  804 	mov	a,r7
      0002B9 F4               [12]  805 	cpl	a
      0002BA 53 06 0F         [24]  806 	anl	ar6,#0x0f
      0002BD 7F 00            [12]  807 	mov	r7,#0x00
                                    808 ;	../dshot.c:100: return (frame << 4) | crc;
      0002BF ED               [12]  809 	mov	a,r5
      0002C0 C4               [12]  810 	swap	a
      0002C1 54 F0            [12]  811 	anl	a,#0xf0
      0002C3 CC               [12]  812 	xch	a,r4
      0002C4 C4               [12]  813 	swap	a
      0002C5 CC               [12]  814 	xch	a,r4
      0002C6 6C               [12]  815 	xrl	a,r4
      0002C7 CC               [12]  816 	xch	a,r4
      0002C8 54 F0            [12]  817 	anl	a,#0xf0
      0002CA CC               [12]  818 	xch	a,r4
      0002CB 6C               [12]  819 	xrl	a,r4
      0002CC FD               [12]  820 	mov	r5,a
      0002CD EE               [12]  821 	mov	a,r6
      0002CE 4C               [12]  822 	orl	a,r4
      0002CF F5 82            [12]  823 	mov	dpl,a
      0002D1 EF               [12]  824 	mov	a,r7
      0002D2 4D               [12]  825 	orl	a,r5
      0002D3 F5 83            [12]  826 	mov	dph,a
                                    827 ;	../dshot.c:101: }
      0002D5 22               [24]  828 	ret
                                    829 ;------------------------------------------------------------
                                    830 ;Allocation info for local variables in function 'crc_decode'
                                    831 ;------------------------------------------------------------
                                    832 ;tel_frame     Allocated to registers r6 r7 
                                    833 ;crc_value     Allocated to registers 
                                    834 ;------------------------------------------------------------
                                    835 ;	../dshot.c:103: uint16_t crc_decode(uint16_t tel_frame)
                                    836 ;	-----------------------------------------
                                    837 ;	 function crc_decode
                                    838 ;	-----------------------------------------
      0002D6                        839 _crc_decode:
      0002D6 AE 82            [24]  840 	mov	r6, dpl
                                    841 ;	../dshot.c:106: uint8_t crc_value = tel_frame & 0b0000000000001111;
      0002D8 53 06 0F         [24]  842 	anl	ar6,#0x0f
                                    843 ;	../dshot.c:107: return crc_value;
      0002DB 7F 00            [12]  844 	mov	r7,#0x00
      0002DD 8E 82            [24]  845 	mov	dpl, r6
      0002DF 8F 83            [24]  846 	mov	dph, r7
                                    847 ;	../dshot.c:108: }
      0002E1 22               [24]  848 	ret
                                    849 ;------------------------------------------------------------
                                    850 ;Allocation info for local variables in function 'send_dshot_frame'
                                    851 ;------------------------------------------------------------
                                    852 ;frame         Allocated to registers r6 r7 
                                    853 ;------------------------------------------------------------
                                    854 ;	../dshot.c:110: void send_dshot_frame(uint16_t frame)
                                    855 ;	-----------------------------------------
                                    856 ;	 function send_dshot_frame
                                    857 ;	-----------------------------------------
      0002E2                        858 _send_dshot_frame:
      0002E2 AE 82            [24]  859 	mov	r6, dpl
      0002E4 AF 83            [24]  860 	mov	r7, dph
                                    861 ;	../dshot.c:112: EA = 0; // disable global interrupt
                                    862 ;	assignBit
      0002E6 C2 AF            [12]  863 	clr	_EA
                                    864 ;	../dshot.c:113: SEND_BIT(frame, 0x8000);
      0002E8 EF               [12]  865 	mov	a,r7
      0002E9 30 E7 40         [24]  866 	jnb	acc.7,00102$
                                    867 ;	assignBit
      0002EC C2 97            [12]  868 	clr	_P1_7
      0002EE 00               [12]  869 	nop	
      0002EF 00               [12]  870 	nop	
      0002F0 00               [12]  871 	nop	
      0002F1 00               [12]  872 	nop	
      0002F2 00               [12]  873 	nop	
      0002F3 00               [12]  874 	nop	
      0002F4 00               [12]  875 	nop	
      0002F5 00               [12]  876 	nop	
      0002F6 00               [12]  877 	nop	
      0002F7 00               [12]  878 	nop	
      0002F8 00               [12]  879 	nop	
      0002F9 00               [12]  880 	nop	
      0002FA 00               [12]  881 	nop	
      0002FB 00               [12]  882 	nop	
      0002FC 00               [12]  883 	nop	
      0002FD 00               [12]  884 	nop	
      0002FE 00               [12]  885 	nop	
      0002FF 00               [12]  886 	nop	
      000300 00               [12]  887 	nop	
      000301 00               [12]  888 	nop	
      000302 00               [12]  889 	nop	
      000303 00               [12]  890 	nop	
      000304 00               [12]  891 	nop	
      000305 00               [12]  892 	nop	
      000306 00               [12]  893 	nop	
      000307 00               [12]  894 	nop	
      000308 00               [12]  895 	nop	
      000309 00               [12]  896 	nop	
      00030A 00               [12]  897 	nop	
      00030B 00               [12]  898 	nop	
      00030C 00               [12]  899 	nop	
      00030D 00               [12]  900 	nop	
      00030E 00               [12]  901 	nop	
      00030F 00               [12]  902 	nop	
      000310 00               [12]  903 	nop	
      000311 00               [12]  904 	nop	
      000312 00               [12]  905 	nop	
      000313 00               [12]  906 	nop	
      000314 00               [12]  907 	nop	
      000315 00               [12]  908 	nop	
      000316 00               [12]  909 	nop	
      000317 00               [12]  910 	nop	
      000318 00               [12]  911 	nop	
      000319 00               [12]  912 	nop	
      00031A 00               [12]  913 	nop	
      00031B 00               [12]  914 	nop	
      00031C 00               [12]  915 	nop	
      00031D 00               [12]  916 	nop	
      00031E 00               [12]  917 	nop	
      00031F 00               [12]  918 	nop	
      000320 00               [12]  919 	nop	
      000321 00               [12]  920 	nop	
      000322 00               [12]  921 	nop	
      000323 00               [12]  922 	nop	
      000324 00               [12]  923 	nop	
      000325 00               [12]  924 	nop	
                                    925 ;	assignBit
      000326 D2 97            [12]  926 	setb	_P1_7
      000328 00               [12]  927 	nop	
      000329 00               [12]  928 	nop	
      00032A 80 43            [24]  929 	sjmp	00103$
      00032C                        930 00102$:
                                    931 ;	assignBit
      00032C C2 97            [12]  932 	clr	_P1_7
      00032E 00               [12]  933 	nop	
      00032F 00               [12]  934 	nop	
      000330 00               [12]  935 	nop	
      000331 00               [12]  936 	nop	
      000332 00               [12]  937 	nop	
      000333 00               [12]  938 	nop	
      000334 00               [12]  939 	nop	
      000335 00               [12]  940 	nop	
      000336 00               [12]  941 	nop	
      000337 00               [12]  942 	nop	
      000338 00               [12]  943 	nop	
      000339 00               [12]  944 	nop	
      00033A 00               [12]  945 	nop	
      00033B 00               [12]  946 	nop	
      00033C 00               [12]  947 	nop	
      00033D 00               [12]  948 	nop	
      00033E 00               [12]  949 	nop	
      00033F 00               [12]  950 	nop	
      000340 00               [12]  951 	nop	
      000341 00               [12]  952 	nop	
      000342 00               [12]  953 	nop	
      000343 00               [12]  954 	nop	
      000344 00               [12]  955 	nop	
      000345 00               [12]  956 	nop	
      000346 00               [12]  957 	nop	
      000347 00               [12]  958 	nop	
      000348 00               [12]  959 	nop	
                                    960 ;	assignBit
      000349 D2 97            [12]  961 	setb	_P1_7
      00034B 00               [12]  962 	nop	
      00034C 00               [12]  963 	nop	
      00034D 00               [12]  964 	nop	
      00034E 00               [12]  965 	nop	
      00034F 00               [12]  966 	nop	
      000350 00               [12]  967 	nop	
      000351 00               [12]  968 	nop	
      000352 00               [12]  969 	nop	
      000353 00               [12]  970 	nop	
      000354 00               [12]  971 	nop	
      000355 00               [12]  972 	nop	
      000356 00               [12]  973 	nop	
      000357 00               [12]  974 	nop	
      000358 00               [12]  975 	nop	
      000359 00               [12]  976 	nop	
      00035A 00               [12]  977 	nop	
      00035B 00               [12]  978 	nop	
      00035C 00               [12]  979 	nop	
      00035D 00               [12]  980 	nop	
      00035E 00               [12]  981 	nop	
      00035F 00               [12]  982 	nop	
      000360 00               [12]  983 	nop	
      000361 00               [12]  984 	nop	
      000362 00               [12]  985 	nop	
      000363 00               [12]  986 	nop	
      000364 00               [12]  987 	nop	
      000365 00               [12]  988 	nop	
      000366 00               [12]  989 	nop	
      000367 00               [12]  990 	nop	
      000368 00               [12]  991 	nop	
      000369 00               [12]  992 	nop	
      00036A 00               [12]  993 	nop	
      00036B 00               [12]  994 	nop	
      00036C 00               [12]  995 	nop	
      00036D 00               [12]  996 	nop	
      00036E 00               [12]  997 	nop	
      00036F                        998 00103$:
                                    999 ;	../dshot.c:114: SEND_BIT(frame, 0x4000);
      00036F EF               [12] 1000 	mov	a,r7
      000370 30 E6 40         [24] 1001 	jnb	acc.6,00105$
                                   1002 ;	assignBit
      000373 C2 97            [12] 1003 	clr	_P1_7
      000375 00               [12] 1004 	nop	
      000376 00               [12] 1005 	nop	
      000377 00               [12] 1006 	nop	
      000378 00               [12] 1007 	nop	
      000379 00               [12] 1008 	nop	
      00037A 00               [12] 1009 	nop	
      00037B 00               [12] 1010 	nop	
      00037C 00               [12] 1011 	nop	
      00037D 00               [12] 1012 	nop	
      00037E 00               [12] 1013 	nop	
      00037F 00               [12] 1014 	nop	
      000380 00               [12] 1015 	nop	
      000381 00               [12] 1016 	nop	
      000382 00               [12] 1017 	nop	
      000383 00               [12] 1018 	nop	
      000384 00               [12] 1019 	nop	
      000385 00               [12] 1020 	nop	
      000386 00               [12] 1021 	nop	
      000387 00               [12] 1022 	nop	
      000388 00               [12] 1023 	nop	
      000389 00               [12] 1024 	nop	
      00038A 00               [12] 1025 	nop	
      00038B 00               [12] 1026 	nop	
      00038C 00               [12] 1027 	nop	
      00038D 00               [12] 1028 	nop	
      00038E 00               [12] 1029 	nop	
      00038F 00               [12] 1030 	nop	
      000390 00               [12] 1031 	nop	
      000391 00               [12] 1032 	nop	
      000392 00               [12] 1033 	nop	
      000393 00               [12] 1034 	nop	
      000394 00               [12] 1035 	nop	
      000395 00               [12] 1036 	nop	
      000396 00               [12] 1037 	nop	
      000397 00               [12] 1038 	nop	
      000398 00               [12] 1039 	nop	
      000399 00               [12] 1040 	nop	
      00039A 00               [12] 1041 	nop	
      00039B 00               [12] 1042 	nop	
      00039C 00               [12] 1043 	nop	
      00039D 00               [12] 1044 	nop	
      00039E 00               [12] 1045 	nop	
      00039F 00               [12] 1046 	nop	
      0003A0 00               [12] 1047 	nop	
      0003A1 00               [12] 1048 	nop	
      0003A2 00               [12] 1049 	nop	
      0003A3 00               [12] 1050 	nop	
      0003A4 00               [12] 1051 	nop	
      0003A5 00               [12] 1052 	nop	
      0003A6 00               [12] 1053 	nop	
      0003A7 00               [12] 1054 	nop	
      0003A8 00               [12] 1055 	nop	
      0003A9 00               [12] 1056 	nop	
      0003AA 00               [12] 1057 	nop	
      0003AB 00               [12] 1058 	nop	
      0003AC 00               [12] 1059 	nop	
                                   1060 ;	assignBit
      0003AD D2 97            [12] 1061 	setb	_P1_7
      0003AF 00               [12] 1062 	nop	
      0003B0 00               [12] 1063 	nop	
      0003B1 80 43            [24] 1064 	sjmp	00106$
      0003B3                       1065 00105$:
                                   1066 ;	assignBit
      0003B3 C2 97            [12] 1067 	clr	_P1_7
      0003B5 00               [12] 1068 	nop	
      0003B6 00               [12] 1069 	nop	
      0003B7 00               [12] 1070 	nop	
      0003B8 00               [12] 1071 	nop	
      0003B9 00               [12] 1072 	nop	
      0003BA 00               [12] 1073 	nop	
      0003BB 00               [12] 1074 	nop	
      0003BC 00               [12] 1075 	nop	
      0003BD 00               [12] 1076 	nop	
      0003BE 00               [12] 1077 	nop	
      0003BF 00               [12] 1078 	nop	
      0003C0 00               [12] 1079 	nop	
      0003C1 00               [12] 1080 	nop	
      0003C2 00               [12] 1081 	nop	
      0003C3 00               [12] 1082 	nop	
      0003C4 00               [12] 1083 	nop	
      0003C5 00               [12] 1084 	nop	
      0003C6 00               [12] 1085 	nop	
      0003C7 00               [12] 1086 	nop	
      0003C8 00               [12] 1087 	nop	
      0003C9 00               [12] 1088 	nop	
      0003CA 00               [12] 1089 	nop	
      0003CB 00               [12] 1090 	nop	
      0003CC 00               [12] 1091 	nop	
      0003CD 00               [12] 1092 	nop	
      0003CE 00               [12] 1093 	nop	
      0003CF 00               [12] 1094 	nop	
                                   1095 ;	assignBit
      0003D0 D2 97            [12] 1096 	setb	_P1_7
      0003D2 00               [12] 1097 	nop	
      0003D3 00               [12] 1098 	nop	
      0003D4 00               [12] 1099 	nop	
      0003D5 00               [12] 1100 	nop	
      0003D6 00               [12] 1101 	nop	
      0003D7 00               [12] 1102 	nop	
      0003D8 00               [12] 1103 	nop	
      0003D9 00               [12] 1104 	nop	
      0003DA 00               [12] 1105 	nop	
      0003DB 00               [12] 1106 	nop	
      0003DC 00               [12] 1107 	nop	
      0003DD 00               [12] 1108 	nop	
      0003DE 00               [12] 1109 	nop	
      0003DF 00               [12] 1110 	nop	
      0003E0 00               [12] 1111 	nop	
      0003E1 00               [12] 1112 	nop	
      0003E2 00               [12] 1113 	nop	
      0003E3 00               [12] 1114 	nop	
      0003E4 00               [12] 1115 	nop	
      0003E5 00               [12] 1116 	nop	
      0003E6 00               [12] 1117 	nop	
      0003E7 00               [12] 1118 	nop	
      0003E8 00               [12] 1119 	nop	
      0003E9 00               [12] 1120 	nop	
      0003EA 00               [12] 1121 	nop	
      0003EB 00               [12] 1122 	nop	
      0003EC 00               [12] 1123 	nop	
      0003ED 00               [12] 1124 	nop	
      0003EE 00               [12] 1125 	nop	
      0003EF 00               [12] 1126 	nop	
      0003F0 00               [12] 1127 	nop	
      0003F1 00               [12] 1128 	nop	
      0003F2 00               [12] 1129 	nop	
      0003F3 00               [12] 1130 	nop	
      0003F4 00               [12] 1131 	nop	
      0003F5 00               [12] 1132 	nop	
      0003F6                       1133 00106$:
                                   1134 ;	../dshot.c:115: SEND_BIT(frame, 0x2000);
      0003F6 EF               [12] 1135 	mov	a,r7
      0003F7 30 E5 40         [24] 1136 	jnb	acc.5,00108$
                                   1137 ;	assignBit
      0003FA C2 97            [12] 1138 	clr	_P1_7
      0003FC 00               [12] 1139 	nop	
      0003FD 00               [12] 1140 	nop	
      0003FE 00               [12] 1141 	nop	
      0003FF 00               [12] 1142 	nop	
      000400 00               [12] 1143 	nop	
      000401 00               [12] 1144 	nop	
      000402 00               [12] 1145 	nop	
      000403 00               [12] 1146 	nop	
      000404 00               [12] 1147 	nop	
      000405 00               [12] 1148 	nop	
      000406 00               [12] 1149 	nop	
      000407 00               [12] 1150 	nop	
      000408 00               [12] 1151 	nop	
      000409 00               [12] 1152 	nop	
      00040A 00               [12] 1153 	nop	
      00040B 00               [12] 1154 	nop	
      00040C 00               [12] 1155 	nop	
      00040D 00               [12] 1156 	nop	
      00040E 00               [12] 1157 	nop	
      00040F 00               [12] 1158 	nop	
      000410 00               [12] 1159 	nop	
      000411 00               [12] 1160 	nop	
      000412 00               [12] 1161 	nop	
      000413 00               [12] 1162 	nop	
      000414 00               [12] 1163 	nop	
      000415 00               [12] 1164 	nop	
      000416 00               [12] 1165 	nop	
      000417 00               [12] 1166 	nop	
      000418 00               [12] 1167 	nop	
      000419 00               [12] 1168 	nop	
      00041A 00               [12] 1169 	nop	
      00041B 00               [12] 1170 	nop	
      00041C 00               [12] 1171 	nop	
      00041D 00               [12] 1172 	nop	
      00041E 00               [12] 1173 	nop	
      00041F 00               [12] 1174 	nop	
      000420 00               [12] 1175 	nop	
      000421 00               [12] 1176 	nop	
      000422 00               [12] 1177 	nop	
      000423 00               [12] 1178 	nop	
      000424 00               [12] 1179 	nop	
      000425 00               [12] 1180 	nop	
      000426 00               [12] 1181 	nop	
      000427 00               [12] 1182 	nop	
      000428 00               [12] 1183 	nop	
      000429 00               [12] 1184 	nop	
      00042A 00               [12] 1185 	nop	
      00042B 00               [12] 1186 	nop	
      00042C 00               [12] 1187 	nop	
      00042D 00               [12] 1188 	nop	
      00042E 00               [12] 1189 	nop	
      00042F 00               [12] 1190 	nop	
      000430 00               [12] 1191 	nop	
      000431 00               [12] 1192 	nop	
      000432 00               [12] 1193 	nop	
      000433 00               [12] 1194 	nop	
                                   1195 ;	assignBit
      000434 D2 97            [12] 1196 	setb	_P1_7
      000436 00               [12] 1197 	nop	
      000437 00               [12] 1198 	nop	
      000438 80 43            [24] 1199 	sjmp	00109$
      00043A                       1200 00108$:
                                   1201 ;	assignBit
      00043A C2 97            [12] 1202 	clr	_P1_7
      00043C 00               [12] 1203 	nop	
      00043D 00               [12] 1204 	nop	
      00043E 00               [12] 1205 	nop	
      00043F 00               [12] 1206 	nop	
      000440 00               [12] 1207 	nop	
      000441 00               [12] 1208 	nop	
      000442 00               [12] 1209 	nop	
      000443 00               [12] 1210 	nop	
      000444 00               [12] 1211 	nop	
      000445 00               [12] 1212 	nop	
      000446 00               [12] 1213 	nop	
      000447 00               [12] 1214 	nop	
      000448 00               [12] 1215 	nop	
      000449 00               [12] 1216 	nop	
      00044A 00               [12] 1217 	nop	
      00044B 00               [12] 1218 	nop	
      00044C 00               [12] 1219 	nop	
      00044D 00               [12] 1220 	nop	
      00044E 00               [12] 1221 	nop	
      00044F 00               [12] 1222 	nop	
      000450 00               [12] 1223 	nop	
      000451 00               [12] 1224 	nop	
      000452 00               [12] 1225 	nop	
      000453 00               [12] 1226 	nop	
      000454 00               [12] 1227 	nop	
      000455 00               [12] 1228 	nop	
      000456 00               [12] 1229 	nop	
                                   1230 ;	assignBit
      000457 D2 97            [12] 1231 	setb	_P1_7
      000459 00               [12] 1232 	nop	
      00045A 00               [12] 1233 	nop	
      00045B 00               [12] 1234 	nop	
      00045C 00               [12] 1235 	nop	
      00045D 00               [12] 1236 	nop	
      00045E 00               [12] 1237 	nop	
      00045F 00               [12] 1238 	nop	
      000460 00               [12] 1239 	nop	
      000461 00               [12] 1240 	nop	
      000462 00               [12] 1241 	nop	
      000463 00               [12] 1242 	nop	
      000464 00               [12] 1243 	nop	
      000465 00               [12] 1244 	nop	
      000466 00               [12] 1245 	nop	
      000467 00               [12] 1246 	nop	
      000468 00               [12] 1247 	nop	
      000469 00               [12] 1248 	nop	
      00046A 00               [12] 1249 	nop	
      00046B 00               [12] 1250 	nop	
      00046C 00               [12] 1251 	nop	
      00046D 00               [12] 1252 	nop	
      00046E 00               [12] 1253 	nop	
      00046F 00               [12] 1254 	nop	
      000470 00               [12] 1255 	nop	
      000471 00               [12] 1256 	nop	
      000472 00               [12] 1257 	nop	
      000473 00               [12] 1258 	nop	
      000474 00               [12] 1259 	nop	
      000475 00               [12] 1260 	nop	
      000476 00               [12] 1261 	nop	
      000477 00               [12] 1262 	nop	
      000478 00               [12] 1263 	nop	
      000479 00               [12] 1264 	nop	
      00047A 00               [12] 1265 	nop	
      00047B 00               [12] 1266 	nop	
      00047C 00               [12] 1267 	nop	
      00047D                       1268 00109$:
                                   1269 ;	../dshot.c:116: SEND_BIT(frame, 0x1000);
      00047D EF               [12] 1270 	mov	a,r7
      00047E 30 E4 40         [24] 1271 	jnb	acc.4,00111$
                                   1272 ;	assignBit
      000481 C2 97            [12] 1273 	clr	_P1_7
      000483 00               [12] 1274 	nop	
      000484 00               [12] 1275 	nop	
      000485 00               [12] 1276 	nop	
      000486 00               [12] 1277 	nop	
      000487 00               [12] 1278 	nop	
      000488 00               [12] 1279 	nop	
      000489 00               [12] 1280 	nop	
      00048A 00               [12] 1281 	nop	
      00048B 00               [12] 1282 	nop	
      00048C 00               [12] 1283 	nop	
      00048D 00               [12] 1284 	nop	
      00048E 00               [12] 1285 	nop	
      00048F 00               [12] 1286 	nop	
      000490 00               [12] 1287 	nop	
      000491 00               [12] 1288 	nop	
      000492 00               [12] 1289 	nop	
      000493 00               [12] 1290 	nop	
      000494 00               [12] 1291 	nop	
      000495 00               [12] 1292 	nop	
      000496 00               [12] 1293 	nop	
      000497 00               [12] 1294 	nop	
      000498 00               [12] 1295 	nop	
      000499 00               [12] 1296 	nop	
      00049A 00               [12] 1297 	nop	
      00049B 00               [12] 1298 	nop	
      00049C 00               [12] 1299 	nop	
      00049D 00               [12] 1300 	nop	
      00049E 00               [12] 1301 	nop	
      00049F 00               [12] 1302 	nop	
      0004A0 00               [12] 1303 	nop	
      0004A1 00               [12] 1304 	nop	
      0004A2 00               [12] 1305 	nop	
      0004A3 00               [12] 1306 	nop	
      0004A4 00               [12] 1307 	nop	
      0004A5 00               [12] 1308 	nop	
      0004A6 00               [12] 1309 	nop	
      0004A7 00               [12] 1310 	nop	
      0004A8 00               [12] 1311 	nop	
      0004A9 00               [12] 1312 	nop	
      0004AA 00               [12] 1313 	nop	
      0004AB 00               [12] 1314 	nop	
      0004AC 00               [12] 1315 	nop	
      0004AD 00               [12] 1316 	nop	
      0004AE 00               [12] 1317 	nop	
      0004AF 00               [12] 1318 	nop	
      0004B0 00               [12] 1319 	nop	
      0004B1 00               [12] 1320 	nop	
      0004B2 00               [12] 1321 	nop	
      0004B3 00               [12] 1322 	nop	
      0004B4 00               [12] 1323 	nop	
      0004B5 00               [12] 1324 	nop	
      0004B6 00               [12] 1325 	nop	
      0004B7 00               [12] 1326 	nop	
      0004B8 00               [12] 1327 	nop	
      0004B9 00               [12] 1328 	nop	
      0004BA 00               [12] 1329 	nop	
                                   1330 ;	assignBit
      0004BB D2 97            [12] 1331 	setb	_P1_7
      0004BD 00               [12] 1332 	nop	
      0004BE 00               [12] 1333 	nop	
      0004BF 80 43            [24] 1334 	sjmp	00112$
      0004C1                       1335 00111$:
                                   1336 ;	assignBit
      0004C1 C2 97            [12] 1337 	clr	_P1_7
      0004C3 00               [12] 1338 	nop	
      0004C4 00               [12] 1339 	nop	
      0004C5 00               [12] 1340 	nop	
      0004C6 00               [12] 1341 	nop	
      0004C7 00               [12] 1342 	nop	
      0004C8 00               [12] 1343 	nop	
      0004C9 00               [12] 1344 	nop	
      0004CA 00               [12] 1345 	nop	
      0004CB 00               [12] 1346 	nop	
      0004CC 00               [12] 1347 	nop	
      0004CD 00               [12] 1348 	nop	
      0004CE 00               [12] 1349 	nop	
      0004CF 00               [12] 1350 	nop	
      0004D0 00               [12] 1351 	nop	
      0004D1 00               [12] 1352 	nop	
      0004D2 00               [12] 1353 	nop	
      0004D3 00               [12] 1354 	nop	
      0004D4 00               [12] 1355 	nop	
      0004D5 00               [12] 1356 	nop	
      0004D6 00               [12] 1357 	nop	
      0004D7 00               [12] 1358 	nop	
      0004D8 00               [12] 1359 	nop	
      0004D9 00               [12] 1360 	nop	
      0004DA 00               [12] 1361 	nop	
      0004DB 00               [12] 1362 	nop	
      0004DC 00               [12] 1363 	nop	
      0004DD 00               [12] 1364 	nop	
                                   1365 ;	assignBit
      0004DE D2 97            [12] 1366 	setb	_P1_7
      0004E0 00               [12] 1367 	nop	
      0004E1 00               [12] 1368 	nop	
      0004E2 00               [12] 1369 	nop	
      0004E3 00               [12] 1370 	nop	
      0004E4 00               [12] 1371 	nop	
      0004E5 00               [12] 1372 	nop	
      0004E6 00               [12] 1373 	nop	
      0004E7 00               [12] 1374 	nop	
      0004E8 00               [12] 1375 	nop	
      0004E9 00               [12] 1376 	nop	
      0004EA 00               [12] 1377 	nop	
      0004EB 00               [12] 1378 	nop	
      0004EC 00               [12] 1379 	nop	
      0004ED 00               [12] 1380 	nop	
      0004EE 00               [12] 1381 	nop	
      0004EF 00               [12] 1382 	nop	
      0004F0 00               [12] 1383 	nop	
      0004F1 00               [12] 1384 	nop	
      0004F2 00               [12] 1385 	nop	
      0004F3 00               [12] 1386 	nop	
      0004F4 00               [12] 1387 	nop	
      0004F5 00               [12] 1388 	nop	
      0004F6 00               [12] 1389 	nop	
      0004F7 00               [12] 1390 	nop	
      0004F8 00               [12] 1391 	nop	
      0004F9 00               [12] 1392 	nop	
      0004FA 00               [12] 1393 	nop	
      0004FB 00               [12] 1394 	nop	
      0004FC 00               [12] 1395 	nop	
      0004FD 00               [12] 1396 	nop	
      0004FE 00               [12] 1397 	nop	
      0004FF 00               [12] 1398 	nop	
      000500 00               [12] 1399 	nop	
      000501 00               [12] 1400 	nop	
      000502 00               [12] 1401 	nop	
      000503 00               [12] 1402 	nop	
      000504                       1403 00112$:
                                   1404 ;	../dshot.c:117: SEND_BIT(frame, 0x0800);
      000504 EF               [12] 1405 	mov	a,r7
      000505 30 E3 40         [24] 1406 	jnb	acc.3,00114$
                                   1407 ;	assignBit
      000508 C2 97            [12] 1408 	clr	_P1_7
      00050A 00               [12] 1409 	nop	
      00050B 00               [12] 1410 	nop	
      00050C 00               [12] 1411 	nop	
      00050D 00               [12] 1412 	nop	
      00050E 00               [12] 1413 	nop	
      00050F 00               [12] 1414 	nop	
      000510 00               [12] 1415 	nop	
      000511 00               [12] 1416 	nop	
      000512 00               [12] 1417 	nop	
      000513 00               [12] 1418 	nop	
      000514 00               [12] 1419 	nop	
      000515 00               [12] 1420 	nop	
      000516 00               [12] 1421 	nop	
      000517 00               [12] 1422 	nop	
      000518 00               [12] 1423 	nop	
      000519 00               [12] 1424 	nop	
      00051A 00               [12] 1425 	nop	
      00051B 00               [12] 1426 	nop	
      00051C 00               [12] 1427 	nop	
      00051D 00               [12] 1428 	nop	
      00051E 00               [12] 1429 	nop	
      00051F 00               [12] 1430 	nop	
      000520 00               [12] 1431 	nop	
      000521 00               [12] 1432 	nop	
      000522 00               [12] 1433 	nop	
      000523 00               [12] 1434 	nop	
      000524 00               [12] 1435 	nop	
      000525 00               [12] 1436 	nop	
      000526 00               [12] 1437 	nop	
      000527 00               [12] 1438 	nop	
      000528 00               [12] 1439 	nop	
      000529 00               [12] 1440 	nop	
      00052A 00               [12] 1441 	nop	
      00052B 00               [12] 1442 	nop	
      00052C 00               [12] 1443 	nop	
      00052D 00               [12] 1444 	nop	
      00052E 00               [12] 1445 	nop	
      00052F 00               [12] 1446 	nop	
      000530 00               [12] 1447 	nop	
      000531 00               [12] 1448 	nop	
      000532 00               [12] 1449 	nop	
      000533 00               [12] 1450 	nop	
      000534 00               [12] 1451 	nop	
      000535 00               [12] 1452 	nop	
      000536 00               [12] 1453 	nop	
      000537 00               [12] 1454 	nop	
      000538 00               [12] 1455 	nop	
      000539 00               [12] 1456 	nop	
      00053A 00               [12] 1457 	nop	
      00053B 00               [12] 1458 	nop	
      00053C 00               [12] 1459 	nop	
      00053D 00               [12] 1460 	nop	
      00053E 00               [12] 1461 	nop	
      00053F 00               [12] 1462 	nop	
      000540 00               [12] 1463 	nop	
      000541 00               [12] 1464 	nop	
                                   1465 ;	assignBit
      000542 D2 97            [12] 1466 	setb	_P1_7
      000544 00               [12] 1467 	nop	
      000545 00               [12] 1468 	nop	
      000546 80 43            [24] 1469 	sjmp	00115$
      000548                       1470 00114$:
                                   1471 ;	assignBit
      000548 C2 97            [12] 1472 	clr	_P1_7
      00054A 00               [12] 1473 	nop	
      00054B 00               [12] 1474 	nop	
      00054C 00               [12] 1475 	nop	
      00054D 00               [12] 1476 	nop	
      00054E 00               [12] 1477 	nop	
      00054F 00               [12] 1478 	nop	
      000550 00               [12] 1479 	nop	
      000551 00               [12] 1480 	nop	
      000552 00               [12] 1481 	nop	
      000553 00               [12] 1482 	nop	
      000554 00               [12] 1483 	nop	
      000555 00               [12] 1484 	nop	
      000556 00               [12] 1485 	nop	
      000557 00               [12] 1486 	nop	
      000558 00               [12] 1487 	nop	
      000559 00               [12] 1488 	nop	
      00055A 00               [12] 1489 	nop	
      00055B 00               [12] 1490 	nop	
      00055C 00               [12] 1491 	nop	
      00055D 00               [12] 1492 	nop	
      00055E 00               [12] 1493 	nop	
      00055F 00               [12] 1494 	nop	
      000560 00               [12] 1495 	nop	
      000561 00               [12] 1496 	nop	
      000562 00               [12] 1497 	nop	
      000563 00               [12] 1498 	nop	
      000564 00               [12] 1499 	nop	
                                   1500 ;	assignBit
      000565 D2 97            [12] 1501 	setb	_P1_7
      000567 00               [12] 1502 	nop	
      000568 00               [12] 1503 	nop	
      000569 00               [12] 1504 	nop	
      00056A 00               [12] 1505 	nop	
      00056B 00               [12] 1506 	nop	
      00056C 00               [12] 1507 	nop	
      00056D 00               [12] 1508 	nop	
      00056E 00               [12] 1509 	nop	
      00056F 00               [12] 1510 	nop	
      000570 00               [12] 1511 	nop	
      000571 00               [12] 1512 	nop	
      000572 00               [12] 1513 	nop	
      000573 00               [12] 1514 	nop	
      000574 00               [12] 1515 	nop	
      000575 00               [12] 1516 	nop	
      000576 00               [12] 1517 	nop	
      000577 00               [12] 1518 	nop	
      000578 00               [12] 1519 	nop	
      000579 00               [12] 1520 	nop	
      00057A 00               [12] 1521 	nop	
      00057B 00               [12] 1522 	nop	
      00057C 00               [12] 1523 	nop	
      00057D 00               [12] 1524 	nop	
      00057E 00               [12] 1525 	nop	
      00057F 00               [12] 1526 	nop	
      000580 00               [12] 1527 	nop	
      000581 00               [12] 1528 	nop	
      000582 00               [12] 1529 	nop	
      000583 00               [12] 1530 	nop	
      000584 00               [12] 1531 	nop	
      000585 00               [12] 1532 	nop	
      000586 00               [12] 1533 	nop	
      000587 00               [12] 1534 	nop	
      000588 00               [12] 1535 	nop	
      000589 00               [12] 1536 	nop	
      00058A 00               [12] 1537 	nop	
      00058B                       1538 00115$:
                                   1539 ;	../dshot.c:118: SEND_BIT(frame, 0x0400);
      00058B EF               [12] 1540 	mov	a,r7
      00058C 30 E2 40         [24] 1541 	jnb	acc.2,00117$
                                   1542 ;	assignBit
      00058F C2 97            [12] 1543 	clr	_P1_7
      000591 00               [12] 1544 	nop	
      000592 00               [12] 1545 	nop	
      000593 00               [12] 1546 	nop	
      000594 00               [12] 1547 	nop	
      000595 00               [12] 1548 	nop	
      000596 00               [12] 1549 	nop	
      000597 00               [12] 1550 	nop	
      000598 00               [12] 1551 	nop	
      000599 00               [12] 1552 	nop	
      00059A 00               [12] 1553 	nop	
      00059B 00               [12] 1554 	nop	
      00059C 00               [12] 1555 	nop	
      00059D 00               [12] 1556 	nop	
      00059E 00               [12] 1557 	nop	
      00059F 00               [12] 1558 	nop	
      0005A0 00               [12] 1559 	nop	
      0005A1 00               [12] 1560 	nop	
      0005A2 00               [12] 1561 	nop	
      0005A3 00               [12] 1562 	nop	
      0005A4 00               [12] 1563 	nop	
      0005A5 00               [12] 1564 	nop	
      0005A6 00               [12] 1565 	nop	
      0005A7 00               [12] 1566 	nop	
      0005A8 00               [12] 1567 	nop	
      0005A9 00               [12] 1568 	nop	
      0005AA 00               [12] 1569 	nop	
      0005AB 00               [12] 1570 	nop	
      0005AC 00               [12] 1571 	nop	
      0005AD 00               [12] 1572 	nop	
      0005AE 00               [12] 1573 	nop	
      0005AF 00               [12] 1574 	nop	
      0005B0 00               [12] 1575 	nop	
      0005B1 00               [12] 1576 	nop	
      0005B2 00               [12] 1577 	nop	
      0005B3 00               [12] 1578 	nop	
      0005B4 00               [12] 1579 	nop	
      0005B5 00               [12] 1580 	nop	
      0005B6 00               [12] 1581 	nop	
      0005B7 00               [12] 1582 	nop	
      0005B8 00               [12] 1583 	nop	
      0005B9 00               [12] 1584 	nop	
      0005BA 00               [12] 1585 	nop	
      0005BB 00               [12] 1586 	nop	
      0005BC 00               [12] 1587 	nop	
      0005BD 00               [12] 1588 	nop	
      0005BE 00               [12] 1589 	nop	
      0005BF 00               [12] 1590 	nop	
      0005C0 00               [12] 1591 	nop	
      0005C1 00               [12] 1592 	nop	
      0005C2 00               [12] 1593 	nop	
      0005C3 00               [12] 1594 	nop	
      0005C4 00               [12] 1595 	nop	
      0005C5 00               [12] 1596 	nop	
      0005C6 00               [12] 1597 	nop	
      0005C7 00               [12] 1598 	nop	
      0005C8 00               [12] 1599 	nop	
                                   1600 ;	assignBit
      0005C9 D2 97            [12] 1601 	setb	_P1_7
      0005CB 00               [12] 1602 	nop	
      0005CC 00               [12] 1603 	nop	
      0005CD 80 43            [24] 1604 	sjmp	00118$
      0005CF                       1605 00117$:
                                   1606 ;	assignBit
      0005CF C2 97            [12] 1607 	clr	_P1_7
      0005D1 00               [12] 1608 	nop	
      0005D2 00               [12] 1609 	nop	
      0005D3 00               [12] 1610 	nop	
      0005D4 00               [12] 1611 	nop	
      0005D5 00               [12] 1612 	nop	
      0005D6 00               [12] 1613 	nop	
      0005D7 00               [12] 1614 	nop	
      0005D8 00               [12] 1615 	nop	
      0005D9 00               [12] 1616 	nop	
      0005DA 00               [12] 1617 	nop	
      0005DB 00               [12] 1618 	nop	
      0005DC 00               [12] 1619 	nop	
      0005DD 00               [12] 1620 	nop	
      0005DE 00               [12] 1621 	nop	
      0005DF 00               [12] 1622 	nop	
      0005E0 00               [12] 1623 	nop	
      0005E1 00               [12] 1624 	nop	
      0005E2 00               [12] 1625 	nop	
      0005E3 00               [12] 1626 	nop	
      0005E4 00               [12] 1627 	nop	
      0005E5 00               [12] 1628 	nop	
      0005E6 00               [12] 1629 	nop	
      0005E7 00               [12] 1630 	nop	
      0005E8 00               [12] 1631 	nop	
      0005E9 00               [12] 1632 	nop	
      0005EA 00               [12] 1633 	nop	
      0005EB 00               [12] 1634 	nop	
                                   1635 ;	assignBit
      0005EC D2 97            [12] 1636 	setb	_P1_7
      0005EE 00               [12] 1637 	nop	
      0005EF 00               [12] 1638 	nop	
      0005F0 00               [12] 1639 	nop	
      0005F1 00               [12] 1640 	nop	
      0005F2 00               [12] 1641 	nop	
      0005F3 00               [12] 1642 	nop	
      0005F4 00               [12] 1643 	nop	
      0005F5 00               [12] 1644 	nop	
      0005F6 00               [12] 1645 	nop	
      0005F7 00               [12] 1646 	nop	
      0005F8 00               [12] 1647 	nop	
      0005F9 00               [12] 1648 	nop	
      0005FA 00               [12] 1649 	nop	
      0005FB 00               [12] 1650 	nop	
      0005FC 00               [12] 1651 	nop	
      0005FD 00               [12] 1652 	nop	
      0005FE 00               [12] 1653 	nop	
      0005FF 00               [12] 1654 	nop	
      000600 00               [12] 1655 	nop	
      000601 00               [12] 1656 	nop	
      000602 00               [12] 1657 	nop	
      000603 00               [12] 1658 	nop	
      000604 00               [12] 1659 	nop	
      000605 00               [12] 1660 	nop	
      000606 00               [12] 1661 	nop	
      000607 00               [12] 1662 	nop	
      000608 00               [12] 1663 	nop	
      000609 00               [12] 1664 	nop	
      00060A 00               [12] 1665 	nop	
      00060B 00               [12] 1666 	nop	
      00060C 00               [12] 1667 	nop	
      00060D 00               [12] 1668 	nop	
      00060E 00               [12] 1669 	nop	
      00060F 00               [12] 1670 	nop	
      000610 00               [12] 1671 	nop	
      000611 00               [12] 1672 	nop	
      000612                       1673 00118$:
                                   1674 ;	../dshot.c:119: SEND_BIT(frame, 0x0200);
      000612 EF               [12] 1675 	mov	a,r7
      000613 30 E1 40         [24] 1676 	jnb	acc.1,00120$
                                   1677 ;	assignBit
      000616 C2 97            [12] 1678 	clr	_P1_7
      000618 00               [12] 1679 	nop	
      000619 00               [12] 1680 	nop	
      00061A 00               [12] 1681 	nop	
      00061B 00               [12] 1682 	nop	
      00061C 00               [12] 1683 	nop	
      00061D 00               [12] 1684 	nop	
      00061E 00               [12] 1685 	nop	
      00061F 00               [12] 1686 	nop	
      000620 00               [12] 1687 	nop	
      000621 00               [12] 1688 	nop	
      000622 00               [12] 1689 	nop	
      000623 00               [12] 1690 	nop	
      000624 00               [12] 1691 	nop	
      000625 00               [12] 1692 	nop	
      000626 00               [12] 1693 	nop	
      000627 00               [12] 1694 	nop	
      000628 00               [12] 1695 	nop	
      000629 00               [12] 1696 	nop	
      00062A 00               [12] 1697 	nop	
      00062B 00               [12] 1698 	nop	
      00062C 00               [12] 1699 	nop	
      00062D 00               [12] 1700 	nop	
      00062E 00               [12] 1701 	nop	
      00062F 00               [12] 1702 	nop	
      000630 00               [12] 1703 	nop	
      000631 00               [12] 1704 	nop	
      000632 00               [12] 1705 	nop	
      000633 00               [12] 1706 	nop	
      000634 00               [12] 1707 	nop	
      000635 00               [12] 1708 	nop	
      000636 00               [12] 1709 	nop	
      000637 00               [12] 1710 	nop	
      000638 00               [12] 1711 	nop	
      000639 00               [12] 1712 	nop	
      00063A 00               [12] 1713 	nop	
      00063B 00               [12] 1714 	nop	
      00063C 00               [12] 1715 	nop	
      00063D 00               [12] 1716 	nop	
      00063E 00               [12] 1717 	nop	
      00063F 00               [12] 1718 	nop	
      000640 00               [12] 1719 	nop	
      000641 00               [12] 1720 	nop	
      000642 00               [12] 1721 	nop	
      000643 00               [12] 1722 	nop	
      000644 00               [12] 1723 	nop	
      000645 00               [12] 1724 	nop	
      000646 00               [12] 1725 	nop	
      000647 00               [12] 1726 	nop	
      000648 00               [12] 1727 	nop	
      000649 00               [12] 1728 	nop	
      00064A 00               [12] 1729 	nop	
      00064B 00               [12] 1730 	nop	
      00064C 00               [12] 1731 	nop	
      00064D 00               [12] 1732 	nop	
      00064E 00               [12] 1733 	nop	
      00064F 00               [12] 1734 	nop	
                                   1735 ;	assignBit
      000650 D2 97            [12] 1736 	setb	_P1_7
      000652 00               [12] 1737 	nop	
      000653 00               [12] 1738 	nop	
      000654 80 43            [24] 1739 	sjmp	00121$
      000656                       1740 00120$:
                                   1741 ;	assignBit
      000656 C2 97            [12] 1742 	clr	_P1_7
      000658 00               [12] 1743 	nop	
      000659 00               [12] 1744 	nop	
      00065A 00               [12] 1745 	nop	
      00065B 00               [12] 1746 	nop	
      00065C 00               [12] 1747 	nop	
      00065D 00               [12] 1748 	nop	
      00065E 00               [12] 1749 	nop	
      00065F 00               [12] 1750 	nop	
      000660 00               [12] 1751 	nop	
      000661 00               [12] 1752 	nop	
      000662 00               [12] 1753 	nop	
      000663 00               [12] 1754 	nop	
      000664 00               [12] 1755 	nop	
      000665 00               [12] 1756 	nop	
      000666 00               [12] 1757 	nop	
      000667 00               [12] 1758 	nop	
      000668 00               [12] 1759 	nop	
      000669 00               [12] 1760 	nop	
      00066A 00               [12] 1761 	nop	
      00066B 00               [12] 1762 	nop	
      00066C 00               [12] 1763 	nop	
      00066D 00               [12] 1764 	nop	
      00066E 00               [12] 1765 	nop	
      00066F 00               [12] 1766 	nop	
      000670 00               [12] 1767 	nop	
      000671 00               [12] 1768 	nop	
      000672 00               [12] 1769 	nop	
                                   1770 ;	assignBit
      000673 D2 97            [12] 1771 	setb	_P1_7
      000675 00               [12] 1772 	nop	
      000676 00               [12] 1773 	nop	
      000677 00               [12] 1774 	nop	
      000678 00               [12] 1775 	nop	
      000679 00               [12] 1776 	nop	
      00067A 00               [12] 1777 	nop	
      00067B 00               [12] 1778 	nop	
      00067C 00               [12] 1779 	nop	
      00067D 00               [12] 1780 	nop	
      00067E 00               [12] 1781 	nop	
      00067F 00               [12] 1782 	nop	
      000680 00               [12] 1783 	nop	
      000681 00               [12] 1784 	nop	
      000682 00               [12] 1785 	nop	
      000683 00               [12] 1786 	nop	
      000684 00               [12] 1787 	nop	
      000685 00               [12] 1788 	nop	
      000686 00               [12] 1789 	nop	
      000687 00               [12] 1790 	nop	
      000688 00               [12] 1791 	nop	
      000689 00               [12] 1792 	nop	
      00068A 00               [12] 1793 	nop	
      00068B 00               [12] 1794 	nop	
      00068C 00               [12] 1795 	nop	
      00068D 00               [12] 1796 	nop	
      00068E 00               [12] 1797 	nop	
      00068F 00               [12] 1798 	nop	
      000690 00               [12] 1799 	nop	
      000691 00               [12] 1800 	nop	
      000692 00               [12] 1801 	nop	
      000693 00               [12] 1802 	nop	
      000694 00               [12] 1803 	nop	
      000695 00               [12] 1804 	nop	
      000696 00               [12] 1805 	nop	
      000697 00               [12] 1806 	nop	
      000698 00               [12] 1807 	nop	
      000699                       1808 00121$:
                                   1809 ;	../dshot.c:120: SEND_BIT(frame, 0x0100);
      000699 EF               [12] 1810 	mov	a,r7
      00069A 30 E0 40         [24] 1811 	jnb	acc.0,00123$
                                   1812 ;	assignBit
      00069D C2 97            [12] 1813 	clr	_P1_7
      00069F 00               [12] 1814 	nop	
      0006A0 00               [12] 1815 	nop	
      0006A1 00               [12] 1816 	nop	
      0006A2 00               [12] 1817 	nop	
      0006A3 00               [12] 1818 	nop	
      0006A4 00               [12] 1819 	nop	
      0006A5 00               [12] 1820 	nop	
      0006A6 00               [12] 1821 	nop	
      0006A7 00               [12] 1822 	nop	
      0006A8 00               [12] 1823 	nop	
      0006A9 00               [12] 1824 	nop	
      0006AA 00               [12] 1825 	nop	
      0006AB 00               [12] 1826 	nop	
      0006AC 00               [12] 1827 	nop	
      0006AD 00               [12] 1828 	nop	
      0006AE 00               [12] 1829 	nop	
      0006AF 00               [12] 1830 	nop	
      0006B0 00               [12] 1831 	nop	
      0006B1 00               [12] 1832 	nop	
      0006B2 00               [12] 1833 	nop	
      0006B3 00               [12] 1834 	nop	
      0006B4 00               [12] 1835 	nop	
      0006B5 00               [12] 1836 	nop	
      0006B6 00               [12] 1837 	nop	
      0006B7 00               [12] 1838 	nop	
      0006B8 00               [12] 1839 	nop	
      0006B9 00               [12] 1840 	nop	
      0006BA 00               [12] 1841 	nop	
      0006BB 00               [12] 1842 	nop	
      0006BC 00               [12] 1843 	nop	
      0006BD 00               [12] 1844 	nop	
      0006BE 00               [12] 1845 	nop	
      0006BF 00               [12] 1846 	nop	
      0006C0 00               [12] 1847 	nop	
      0006C1 00               [12] 1848 	nop	
      0006C2 00               [12] 1849 	nop	
      0006C3 00               [12] 1850 	nop	
      0006C4 00               [12] 1851 	nop	
      0006C5 00               [12] 1852 	nop	
      0006C6 00               [12] 1853 	nop	
      0006C7 00               [12] 1854 	nop	
      0006C8 00               [12] 1855 	nop	
      0006C9 00               [12] 1856 	nop	
      0006CA 00               [12] 1857 	nop	
      0006CB 00               [12] 1858 	nop	
      0006CC 00               [12] 1859 	nop	
      0006CD 00               [12] 1860 	nop	
      0006CE 00               [12] 1861 	nop	
      0006CF 00               [12] 1862 	nop	
      0006D0 00               [12] 1863 	nop	
      0006D1 00               [12] 1864 	nop	
      0006D2 00               [12] 1865 	nop	
      0006D3 00               [12] 1866 	nop	
      0006D4 00               [12] 1867 	nop	
      0006D5 00               [12] 1868 	nop	
      0006D6 00               [12] 1869 	nop	
                                   1870 ;	assignBit
      0006D7 D2 97            [12] 1871 	setb	_P1_7
      0006D9 00               [12] 1872 	nop	
      0006DA 00               [12] 1873 	nop	
      0006DB 80 43            [24] 1874 	sjmp	00124$
      0006DD                       1875 00123$:
                                   1876 ;	assignBit
      0006DD C2 97            [12] 1877 	clr	_P1_7
      0006DF 00               [12] 1878 	nop	
      0006E0 00               [12] 1879 	nop	
      0006E1 00               [12] 1880 	nop	
      0006E2 00               [12] 1881 	nop	
      0006E3 00               [12] 1882 	nop	
      0006E4 00               [12] 1883 	nop	
      0006E5 00               [12] 1884 	nop	
      0006E6 00               [12] 1885 	nop	
      0006E7 00               [12] 1886 	nop	
      0006E8 00               [12] 1887 	nop	
      0006E9 00               [12] 1888 	nop	
      0006EA 00               [12] 1889 	nop	
      0006EB 00               [12] 1890 	nop	
      0006EC 00               [12] 1891 	nop	
      0006ED 00               [12] 1892 	nop	
      0006EE 00               [12] 1893 	nop	
      0006EF 00               [12] 1894 	nop	
      0006F0 00               [12] 1895 	nop	
      0006F1 00               [12] 1896 	nop	
      0006F2 00               [12] 1897 	nop	
      0006F3 00               [12] 1898 	nop	
      0006F4 00               [12] 1899 	nop	
      0006F5 00               [12] 1900 	nop	
      0006F6 00               [12] 1901 	nop	
      0006F7 00               [12] 1902 	nop	
      0006F8 00               [12] 1903 	nop	
      0006F9 00               [12] 1904 	nop	
                                   1905 ;	assignBit
      0006FA D2 97            [12] 1906 	setb	_P1_7
      0006FC 00               [12] 1907 	nop	
      0006FD 00               [12] 1908 	nop	
      0006FE 00               [12] 1909 	nop	
      0006FF 00               [12] 1910 	nop	
      000700 00               [12] 1911 	nop	
      000701 00               [12] 1912 	nop	
      000702 00               [12] 1913 	nop	
      000703 00               [12] 1914 	nop	
      000704 00               [12] 1915 	nop	
      000705 00               [12] 1916 	nop	
      000706 00               [12] 1917 	nop	
      000707 00               [12] 1918 	nop	
      000708 00               [12] 1919 	nop	
      000709 00               [12] 1920 	nop	
      00070A 00               [12] 1921 	nop	
      00070B 00               [12] 1922 	nop	
      00070C 00               [12] 1923 	nop	
      00070D 00               [12] 1924 	nop	
      00070E 00               [12] 1925 	nop	
      00070F 00               [12] 1926 	nop	
      000710 00               [12] 1927 	nop	
      000711 00               [12] 1928 	nop	
      000712 00               [12] 1929 	nop	
      000713 00               [12] 1930 	nop	
      000714 00               [12] 1931 	nop	
      000715 00               [12] 1932 	nop	
      000716 00               [12] 1933 	nop	
      000717 00               [12] 1934 	nop	
      000718 00               [12] 1935 	nop	
      000719 00               [12] 1936 	nop	
      00071A 00               [12] 1937 	nop	
      00071B 00               [12] 1938 	nop	
      00071C 00               [12] 1939 	nop	
      00071D 00               [12] 1940 	nop	
      00071E 00               [12] 1941 	nop	
      00071F 00               [12] 1942 	nop	
      000720                       1943 00124$:
                                   1944 ;	../dshot.c:121: SEND_BIT(frame, 0x0080);
      000720 EE               [12] 1945 	mov	a,r6
      000721 30 E7 40         [24] 1946 	jnb	acc.7,00126$
                                   1947 ;	assignBit
      000724 C2 97            [12] 1948 	clr	_P1_7
      000726 00               [12] 1949 	nop	
      000727 00               [12] 1950 	nop	
      000728 00               [12] 1951 	nop	
      000729 00               [12] 1952 	nop	
      00072A 00               [12] 1953 	nop	
      00072B 00               [12] 1954 	nop	
      00072C 00               [12] 1955 	nop	
      00072D 00               [12] 1956 	nop	
      00072E 00               [12] 1957 	nop	
      00072F 00               [12] 1958 	nop	
      000730 00               [12] 1959 	nop	
      000731 00               [12] 1960 	nop	
      000732 00               [12] 1961 	nop	
      000733 00               [12] 1962 	nop	
      000734 00               [12] 1963 	nop	
      000735 00               [12] 1964 	nop	
      000736 00               [12] 1965 	nop	
      000737 00               [12] 1966 	nop	
      000738 00               [12] 1967 	nop	
      000739 00               [12] 1968 	nop	
      00073A 00               [12] 1969 	nop	
      00073B 00               [12] 1970 	nop	
      00073C 00               [12] 1971 	nop	
      00073D 00               [12] 1972 	nop	
      00073E 00               [12] 1973 	nop	
      00073F 00               [12] 1974 	nop	
      000740 00               [12] 1975 	nop	
      000741 00               [12] 1976 	nop	
      000742 00               [12] 1977 	nop	
      000743 00               [12] 1978 	nop	
      000744 00               [12] 1979 	nop	
      000745 00               [12] 1980 	nop	
      000746 00               [12] 1981 	nop	
      000747 00               [12] 1982 	nop	
      000748 00               [12] 1983 	nop	
      000749 00               [12] 1984 	nop	
      00074A 00               [12] 1985 	nop	
      00074B 00               [12] 1986 	nop	
      00074C 00               [12] 1987 	nop	
      00074D 00               [12] 1988 	nop	
      00074E 00               [12] 1989 	nop	
      00074F 00               [12] 1990 	nop	
      000750 00               [12] 1991 	nop	
      000751 00               [12] 1992 	nop	
      000752 00               [12] 1993 	nop	
      000753 00               [12] 1994 	nop	
      000754 00               [12] 1995 	nop	
      000755 00               [12] 1996 	nop	
      000756 00               [12] 1997 	nop	
      000757 00               [12] 1998 	nop	
      000758 00               [12] 1999 	nop	
      000759 00               [12] 2000 	nop	
      00075A 00               [12] 2001 	nop	
      00075B 00               [12] 2002 	nop	
      00075C 00               [12] 2003 	nop	
      00075D 00               [12] 2004 	nop	
                                   2005 ;	assignBit
      00075E D2 97            [12] 2006 	setb	_P1_7
      000760 00               [12] 2007 	nop	
      000761 00               [12] 2008 	nop	
      000762 80 43            [24] 2009 	sjmp	00127$
      000764                       2010 00126$:
                                   2011 ;	assignBit
      000764 C2 97            [12] 2012 	clr	_P1_7
      000766 00               [12] 2013 	nop	
      000767 00               [12] 2014 	nop	
      000768 00               [12] 2015 	nop	
      000769 00               [12] 2016 	nop	
      00076A 00               [12] 2017 	nop	
      00076B 00               [12] 2018 	nop	
      00076C 00               [12] 2019 	nop	
      00076D 00               [12] 2020 	nop	
      00076E 00               [12] 2021 	nop	
      00076F 00               [12] 2022 	nop	
      000770 00               [12] 2023 	nop	
      000771 00               [12] 2024 	nop	
      000772 00               [12] 2025 	nop	
      000773 00               [12] 2026 	nop	
      000774 00               [12] 2027 	nop	
      000775 00               [12] 2028 	nop	
      000776 00               [12] 2029 	nop	
      000777 00               [12] 2030 	nop	
      000778 00               [12] 2031 	nop	
      000779 00               [12] 2032 	nop	
      00077A 00               [12] 2033 	nop	
      00077B 00               [12] 2034 	nop	
      00077C 00               [12] 2035 	nop	
      00077D 00               [12] 2036 	nop	
      00077E 00               [12] 2037 	nop	
      00077F 00               [12] 2038 	nop	
      000780 00               [12] 2039 	nop	
                                   2040 ;	assignBit
      000781 D2 97            [12] 2041 	setb	_P1_7
      000783 00               [12] 2042 	nop	
      000784 00               [12] 2043 	nop	
      000785 00               [12] 2044 	nop	
      000786 00               [12] 2045 	nop	
      000787 00               [12] 2046 	nop	
      000788 00               [12] 2047 	nop	
      000789 00               [12] 2048 	nop	
      00078A 00               [12] 2049 	nop	
      00078B 00               [12] 2050 	nop	
      00078C 00               [12] 2051 	nop	
      00078D 00               [12] 2052 	nop	
      00078E 00               [12] 2053 	nop	
      00078F 00               [12] 2054 	nop	
      000790 00               [12] 2055 	nop	
      000791 00               [12] 2056 	nop	
      000792 00               [12] 2057 	nop	
      000793 00               [12] 2058 	nop	
      000794 00               [12] 2059 	nop	
      000795 00               [12] 2060 	nop	
      000796 00               [12] 2061 	nop	
      000797 00               [12] 2062 	nop	
      000798 00               [12] 2063 	nop	
      000799 00               [12] 2064 	nop	
      00079A 00               [12] 2065 	nop	
      00079B 00               [12] 2066 	nop	
      00079C 00               [12] 2067 	nop	
      00079D 00               [12] 2068 	nop	
      00079E 00               [12] 2069 	nop	
      00079F 00               [12] 2070 	nop	
      0007A0 00               [12] 2071 	nop	
      0007A1 00               [12] 2072 	nop	
      0007A2 00               [12] 2073 	nop	
      0007A3 00               [12] 2074 	nop	
      0007A4 00               [12] 2075 	nop	
      0007A5 00               [12] 2076 	nop	
      0007A6 00               [12] 2077 	nop	
      0007A7                       2078 00127$:
                                   2079 ;	../dshot.c:122: SEND_BIT(frame, 0x0040);
      0007A7 EE               [12] 2080 	mov	a,r6
      0007A8 30 E6 40         [24] 2081 	jnb	acc.6,00129$
                                   2082 ;	assignBit
      0007AB C2 97            [12] 2083 	clr	_P1_7
      0007AD 00               [12] 2084 	nop	
      0007AE 00               [12] 2085 	nop	
      0007AF 00               [12] 2086 	nop	
      0007B0 00               [12] 2087 	nop	
      0007B1 00               [12] 2088 	nop	
      0007B2 00               [12] 2089 	nop	
      0007B3 00               [12] 2090 	nop	
      0007B4 00               [12] 2091 	nop	
      0007B5 00               [12] 2092 	nop	
      0007B6 00               [12] 2093 	nop	
      0007B7 00               [12] 2094 	nop	
      0007B8 00               [12] 2095 	nop	
      0007B9 00               [12] 2096 	nop	
      0007BA 00               [12] 2097 	nop	
      0007BB 00               [12] 2098 	nop	
      0007BC 00               [12] 2099 	nop	
      0007BD 00               [12] 2100 	nop	
      0007BE 00               [12] 2101 	nop	
      0007BF 00               [12] 2102 	nop	
      0007C0 00               [12] 2103 	nop	
      0007C1 00               [12] 2104 	nop	
      0007C2 00               [12] 2105 	nop	
      0007C3 00               [12] 2106 	nop	
      0007C4 00               [12] 2107 	nop	
      0007C5 00               [12] 2108 	nop	
      0007C6 00               [12] 2109 	nop	
      0007C7 00               [12] 2110 	nop	
      0007C8 00               [12] 2111 	nop	
      0007C9 00               [12] 2112 	nop	
      0007CA 00               [12] 2113 	nop	
      0007CB 00               [12] 2114 	nop	
      0007CC 00               [12] 2115 	nop	
      0007CD 00               [12] 2116 	nop	
      0007CE 00               [12] 2117 	nop	
      0007CF 00               [12] 2118 	nop	
      0007D0 00               [12] 2119 	nop	
      0007D1 00               [12] 2120 	nop	
      0007D2 00               [12] 2121 	nop	
      0007D3 00               [12] 2122 	nop	
      0007D4 00               [12] 2123 	nop	
      0007D5 00               [12] 2124 	nop	
      0007D6 00               [12] 2125 	nop	
      0007D7 00               [12] 2126 	nop	
      0007D8 00               [12] 2127 	nop	
      0007D9 00               [12] 2128 	nop	
      0007DA 00               [12] 2129 	nop	
      0007DB 00               [12] 2130 	nop	
      0007DC 00               [12] 2131 	nop	
      0007DD 00               [12] 2132 	nop	
      0007DE 00               [12] 2133 	nop	
      0007DF 00               [12] 2134 	nop	
      0007E0 00               [12] 2135 	nop	
      0007E1 00               [12] 2136 	nop	
      0007E2 00               [12] 2137 	nop	
      0007E3 00               [12] 2138 	nop	
      0007E4 00               [12] 2139 	nop	
                                   2140 ;	assignBit
      0007E5 D2 97            [12] 2141 	setb	_P1_7
      0007E7 00               [12] 2142 	nop	
      0007E8 00               [12] 2143 	nop	
      0007E9 80 43            [24] 2144 	sjmp	00130$
      0007EB                       2145 00129$:
                                   2146 ;	assignBit
      0007EB C2 97            [12] 2147 	clr	_P1_7
      0007ED 00               [12] 2148 	nop	
      0007EE 00               [12] 2149 	nop	
      0007EF 00               [12] 2150 	nop	
      0007F0 00               [12] 2151 	nop	
      0007F1 00               [12] 2152 	nop	
      0007F2 00               [12] 2153 	nop	
      0007F3 00               [12] 2154 	nop	
      0007F4 00               [12] 2155 	nop	
      0007F5 00               [12] 2156 	nop	
      0007F6 00               [12] 2157 	nop	
      0007F7 00               [12] 2158 	nop	
      0007F8 00               [12] 2159 	nop	
      0007F9 00               [12] 2160 	nop	
      0007FA 00               [12] 2161 	nop	
      0007FB 00               [12] 2162 	nop	
      0007FC 00               [12] 2163 	nop	
      0007FD 00               [12] 2164 	nop	
      0007FE 00               [12] 2165 	nop	
      0007FF 00               [12] 2166 	nop	
      000800 00               [12] 2167 	nop	
      000801 00               [12] 2168 	nop	
      000802 00               [12] 2169 	nop	
      000803 00               [12] 2170 	nop	
      000804 00               [12] 2171 	nop	
      000805 00               [12] 2172 	nop	
      000806 00               [12] 2173 	nop	
      000807 00               [12] 2174 	nop	
                                   2175 ;	assignBit
      000808 D2 97            [12] 2176 	setb	_P1_7
      00080A 00               [12] 2177 	nop	
      00080B 00               [12] 2178 	nop	
      00080C 00               [12] 2179 	nop	
      00080D 00               [12] 2180 	nop	
      00080E 00               [12] 2181 	nop	
      00080F 00               [12] 2182 	nop	
      000810 00               [12] 2183 	nop	
      000811 00               [12] 2184 	nop	
      000812 00               [12] 2185 	nop	
      000813 00               [12] 2186 	nop	
      000814 00               [12] 2187 	nop	
      000815 00               [12] 2188 	nop	
      000816 00               [12] 2189 	nop	
      000817 00               [12] 2190 	nop	
      000818 00               [12] 2191 	nop	
      000819 00               [12] 2192 	nop	
      00081A 00               [12] 2193 	nop	
      00081B 00               [12] 2194 	nop	
      00081C 00               [12] 2195 	nop	
      00081D 00               [12] 2196 	nop	
      00081E 00               [12] 2197 	nop	
      00081F 00               [12] 2198 	nop	
      000820 00               [12] 2199 	nop	
      000821 00               [12] 2200 	nop	
      000822 00               [12] 2201 	nop	
      000823 00               [12] 2202 	nop	
      000824 00               [12] 2203 	nop	
      000825 00               [12] 2204 	nop	
      000826 00               [12] 2205 	nop	
      000827 00               [12] 2206 	nop	
      000828 00               [12] 2207 	nop	
      000829 00               [12] 2208 	nop	
      00082A 00               [12] 2209 	nop	
      00082B 00               [12] 2210 	nop	
      00082C 00               [12] 2211 	nop	
      00082D 00               [12] 2212 	nop	
      00082E                       2213 00130$:
                                   2214 ;	../dshot.c:123: SEND_BIT(frame, 0x0020);
      00082E EE               [12] 2215 	mov	a,r6
      00082F 30 E5 40         [24] 2216 	jnb	acc.5,00132$
                                   2217 ;	assignBit
      000832 C2 97            [12] 2218 	clr	_P1_7
      000834 00               [12] 2219 	nop	
      000835 00               [12] 2220 	nop	
      000836 00               [12] 2221 	nop	
      000837 00               [12] 2222 	nop	
      000838 00               [12] 2223 	nop	
      000839 00               [12] 2224 	nop	
      00083A 00               [12] 2225 	nop	
      00083B 00               [12] 2226 	nop	
      00083C 00               [12] 2227 	nop	
      00083D 00               [12] 2228 	nop	
      00083E 00               [12] 2229 	nop	
      00083F 00               [12] 2230 	nop	
      000840 00               [12] 2231 	nop	
      000841 00               [12] 2232 	nop	
      000842 00               [12] 2233 	nop	
      000843 00               [12] 2234 	nop	
      000844 00               [12] 2235 	nop	
      000845 00               [12] 2236 	nop	
      000846 00               [12] 2237 	nop	
      000847 00               [12] 2238 	nop	
      000848 00               [12] 2239 	nop	
      000849 00               [12] 2240 	nop	
      00084A 00               [12] 2241 	nop	
      00084B 00               [12] 2242 	nop	
      00084C 00               [12] 2243 	nop	
      00084D 00               [12] 2244 	nop	
      00084E 00               [12] 2245 	nop	
      00084F 00               [12] 2246 	nop	
      000850 00               [12] 2247 	nop	
      000851 00               [12] 2248 	nop	
      000852 00               [12] 2249 	nop	
      000853 00               [12] 2250 	nop	
      000854 00               [12] 2251 	nop	
      000855 00               [12] 2252 	nop	
      000856 00               [12] 2253 	nop	
      000857 00               [12] 2254 	nop	
      000858 00               [12] 2255 	nop	
      000859 00               [12] 2256 	nop	
      00085A 00               [12] 2257 	nop	
      00085B 00               [12] 2258 	nop	
      00085C 00               [12] 2259 	nop	
      00085D 00               [12] 2260 	nop	
      00085E 00               [12] 2261 	nop	
      00085F 00               [12] 2262 	nop	
      000860 00               [12] 2263 	nop	
      000861 00               [12] 2264 	nop	
      000862 00               [12] 2265 	nop	
      000863 00               [12] 2266 	nop	
      000864 00               [12] 2267 	nop	
      000865 00               [12] 2268 	nop	
      000866 00               [12] 2269 	nop	
      000867 00               [12] 2270 	nop	
      000868 00               [12] 2271 	nop	
      000869 00               [12] 2272 	nop	
      00086A 00               [12] 2273 	nop	
      00086B 00               [12] 2274 	nop	
                                   2275 ;	assignBit
      00086C D2 97            [12] 2276 	setb	_P1_7
      00086E 00               [12] 2277 	nop	
      00086F 00               [12] 2278 	nop	
      000870 80 43            [24] 2279 	sjmp	00133$
      000872                       2280 00132$:
                                   2281 ;	assignBit
      000872 C2 97            [12] 2282 	clr	_P1_7
      000874 00               [12] 2283 	nop	
      000875 00               [12] 2284 	nop	
      000876 00               [12] 2285 	nop	
      000877 00               [12] 2286 	nop	
      000878 00               [12] 2287 	nop	
      000879 00               [12] 2288 	nop	
      00087A 00               [12] 2289 	nop	
      00087B 00               [12] 2290 	nop	
      00087C 00               [12] 2291 	nop	
      00087D 00               [12] 2292 	nop	
      00087E 00               [12] 2293 	nop	
      00087F 00               [12] 2294 	nop	
      000880 00               [12] 2295 	nop	
      000881 00               [12] 2296 	nop	
      000882 00               [12] 2297 	nop	
      000883 00               [12] 2298 	nop	
      000884 00               [12] 2299 	nop	
      000885 00               [12] 2300 	nop	
      000886 00               [12] 2301 	nop	
      000887 00               [12] 2302 	nop	
      000888 00               [12] 2303 	nop	
      000889 00               [12] 2304 	nop	
      00088A 00               [12] 2305 	nop	
      00088B 00               [12] 2306 	nop	
      00088C 00               [12] 2307 	nop	
      00088D 00               [12] 2308 	nop	
      00088E 00               [12] 2309 	nop	
                                   2310 ;	assignBit
      00088F D2 97            [12] 2311 	setb	_P1_7
      000891 00               [12] 2312 	nop	
      000892 00               [12] 2313 	nop	
      000893 00               [12] 2314 	nop	
      000894 00               [12] 2315 	nop	
      000895 00               [12] 2316 	nop	
      000896 00               [12] 2317 	nop	
      000897 00               [12] 2318 	nop	
      000898 00               [12] 2319 	nop	
      000899 00               [12] 2320 	nop	
      00089A 00               [12] 2321 	nop	
      00089B 00               [12] 2322 	nop	
      00089C 00               [12] 2323 	nop	
      00089D 00               [12] 2324 	nop	
      00089E 00               [12] 2325 	nop	
      00089F 00               [12] 2326 	nop	
      0008A0 00               [12] 2327 	nop	
      0008A1 00               [12] 2328 	nop	
      0008A2 00               [12] 2329 	nop	
      0008A3 00               [12] 2330 	nop	
      0008A4 00               [12] 2331 	nop	
      0008A5 00               [12] 2332 	nop	
      0008A6 00               [12] 2333 	nop	
      0008A7 00               [12] 2334 	nop	
      0008A8 00               [12] 2335 	nop	
      0008A9 00               [12] 2336 	nop	
      0008AA 00               [12] 2337 	nop	
      0008AB 00               [12] 2338 	nop	
      0008AC 00               [12] 2339 	nop	
      0008AD 00               [12] 2340 	nop	
      0008AE 00               [12] 2341 	nop	
      0008AF 00               [12] 2342 	nop	
      0008B0 00               [12] 2343 	nop	
      0008B1 00               [12] 2344 	nop	
      0008B2 00               [12] 2345 	nop	
      0008B3 00               [12] 2346 	nop	
      0008B4 00               [12] 2347 	nop	
      0008B5                       2348 00133$:
                                   2349 ;	../dshot.c:124: SEND_BIT(frame, 0x0010);
      0008B5 EE               [12] 2350 	mov	a,r6
      0008B6 30 E4 40         [24] 2351 	jnb	acc.4,00135$
                                   2352 ;	assignBit
      0008B9 C2 97            [12] 2353 	clr	_P1_7
      0008BB 00               [12] 2354 	nop	
      0008BC 00               [12] 2355 	nop	
      0008BD 00               [12] 2356 	nop	
      0008BE 00               [12] 2357 	nop	
      0008BF 00               [12] 2358 	nop	
      0008C0 00               [12] 2359 	nop	
      0008C1 00               [12] 2360 	nop	
      0008C2 00               [12] 2361 	nop	
      0008C3 00               [12] 2362 	nop	
      0008C4 00               [12] 2363 	nop	
      0008C5 00               [12] 2364 	nop	
      0008C6 00               [12] 2365 	nop	
      0008C7 00               [12] 2366 	nop	
      0008C8 00               [12] 2367 	nop	
      0008C9 00               [12] 2368 	nop	
      0008CA 00               [12] 2369 	nop	
      0008CB 00               [12] 2370 	nop	
      0008CC 00               [12] 2371 	nop	
      0008CD 00               [12] 2372 	nop	
      0008CE 00               [12] 2373 	nop	
      0008CF 00               [12] 2374 	nop	
      0008D0 00               [12] 2375 	nop	
      0008D1 00               [12] 2376 	nop	
      0008D2 00               [12] 2377 	nop	
      0008D3 00               [12] 2378 	nop	
      0008D4 00               [12] 2379 	nop	
      0008D5 00               [12] 2380 	nop	
      0008D6 00               [12] 2381 	nop	
      0008D7 00               [12] 2382 	nop	
      0008D8 00               [12] 2383 	nop	
      0008D9 00               [12] 2384 	nop	
      0008DA 00               [12] 2385 	nop	
      0008DB 00               [12] 2386 	nop	
      0008DC 00               [12] 2387 	nop	
      0008DD 00               [12] 2388 	nop	
      0008DE 00               [12] 2389 	nop	
      0008DF 00               [12] 2390 	nop	
      0008E0 00               [12] 2391 	nop	
      0008E1 00               [12] 2392 	nop	
      0008E2 00               [12] 2393 	nop	
      0008E3 00               [12] 2394 	nop	
      0008E4 00               [12] 2395 	nop	
      0008E5 00               [12] 2396 	nop	
      0008E6 00               [12] 2397 	nop	
      0008E7 00               [12] 2398 	nop	
      0008E8 00               [12] 2399 	nop	
      0008E9 00               [12] 2400 	nop	
      0008EA 00               [12] 2401 	nop	
      0008EB 00               [12] 2402 	nop	
      0008EC 00               [12] 2403 	nop	
      0008ED 00               [12] 2404 	nop	
      0008EE 00               [12] 2405 	nop	
      0008EF 00               [12] 2406 	nop	
      0008F0 00               [12] 2407 	nop	
      0008F1 00               [12] 2408 	nop	
      0008F2 00               [12] 2409 	nop	
                                   2410 ;	assignBit
      0008F3 D2 97            [12] 2411 	setb	_P1_7
      0008F5 00               [12] 2412 	nop	
      0008F6 00               [12] 2413 	nop	
      0008F7 80 43            [24] 2414 	sjmp	00136$
      0008F9                       2415 00135$:
                                   2416 ;	assignBit
      0008F9 C2 97            [12] 2417 	clr	_P1_7
      0008FB 00               [12] 2418 	nop	
      0008FC 00               [12] 2419 	nop	
      0008FD 00               [12] 2420 	nop	
      0008FE 00               [12] 2421 	nop	
      0008FF 00               [12] 2422 	nop	
      000900 00               [12] 2423 	nop	
      000901 00               [12] 2424 	nop	
      000902 00               [12] 2425 	nop	
      000903 00               [12] 2426 	nop	
      000904 00               [12] 2427 	nop	
      000905 00               [12] 2428 	nop	
      000906 00               [12] 2429 	nop	
      000907 00               [12] 2430 	nop	
      000908 00               [12] 2431 	nop	
      000909 00               [12] 2432 	nop	
      00090A 00               [12] 2433 	nop	
      00090B 00               [12] 2434 	nop	
      00090C 00               [12] 2435 	nop	
      00090D 00               [12] 2436 	nop	
      00090E 00               [12] 2437 	nop	
      00090F 00               [12] 2438 	nop	
      000910 00               [12] 2439 	nop	
      000911 00               [12] 2440 	nop	
      000912 00               [12] 2441 	nop	
      000913 00               [12] 2442 	nop	
      000914 00               [12] 2443 	nop	
      000915 00               [12] 2444 	nop	
                                   2445 ;	assignBit
      000916 D2 97            [12] 2446 	setb	_P1_7
      000918 00               [12] 2447 	nop	
      000919 00               [12] 2448 	nop	
      00091A 00               [12] 2449 	nop	
      00091B 00               [12] 2450 	nop	
      00091C 00               [12] 2451 	nop	
      00091D 00               [12] 2452 	nop	
      00091E 00               [12] 2453 	nop	
      00091F 00               [12] 2454 	nop	
      000920 00               [12] 2455 	nop	
      000921 00               [12] 2456 	nop	
      000922 00               [12] 2457 	nop	
      000923 00               [12] 2458 	nop	
      000924 00               [12] 2459 	nop	
      000925 00               [12] 2460 	nop	
      000926 00               [12] 2461 	nop	
      000927 00               [12] 2462 	nop	
      000928 00               [12] 2463 	nop	
      000929 00               [12] 2464 	nop	
      00092A 00               [12] 2465 	nop	
      00092B 00               [12] 2466 	nop	
      00092C 00               [12] 2467 	nop	
      00092D 00               [12] 2468 	nop	
      00092E 00               [12] 2469 	nop	
      00092F 00               [12] 2470 	nop	
      000930 00               [12] 2471 	nop	
      000931 00               [12] 2472 	nop	
      000932 00               [12] 2473 	nop	
      000933 00               [12] 2474 	nop	
      000934 00               [12] 2475 	nop	
      000935 00               [12] 2476 	nop	
      000936 00               [12] 2477 	nop	
      000937 00               [12] 2478 	nop	
      000938 00               [12] 2479 	nop	
      000939 00               [12] 2480 	nop	
      00093A 00               [12] 2481 	nop	
      00093B 00               [12] 2482 	nop	
      00093C                       2483 00136$:
                                   2484 ;	../dshot.c:125: SEND_BIT(frame, 0x0008);
      00093C EE               [12] 2485 	mov	a,r6
      00093D 30 E3 40         [24] 2486 	jnb	acc.3,00138$
                                   2487 ;	assignBit
      000940 C2 97            [12] 2488 	clr	_P1_7
      000942 00               [12] 2489 	nop	
      000943 00               [12] 2490 	nop	
      000944 00               [12] 2491 	nop	
      000945 00               [12] 2492 	nop	
      000946 00               [12] 2493 	nop	
      000947 00               [12] 2494 	nop	
      000948 00               [12] 2495 	nop	
      000949 00               [12] 2496 	nop	
      00094A 00               [12] 2497 	nop	
      00094B 00               [12] 2498 	nop	
      00094C 00               [12] 2499 	nop	
      00094D 00               [12] 2500 	nop	
      00094E 00               [12] 2501 	nop	
      00094F 00               [12] 2502 	nop	
      000950 00               [12] 2503 	nop	
      000951 00               [12] 2504 	nop	
      000952 00               [12] 2505 	nop	
      000953 00               [12] 2506 	nop	
      000954 00               [12] 2507 	nop	
      000955 00               [12] 2508 	nop	
      000956 00               [12] 2509 	nop	
      000957 00               [12] 2510 	nop	
      000958 00               [12] 2511 	nop	
      000959 00               [12] 2512 	nop	
      00095A 00               [12] 2513 	nop	
      00095B 00               [12] 2514 	nop	
      00095C 00               [12] 2515 	nop	
      00095D 00               [12] 2516 	nop	
      00095E 00               [12] 2517 	nop	
      00095F 00               [12] 2518 	nop	
      000960 00               [12] 2519 	nop	
      000961 00               [12] 2520 	nop	
      000962 00               [12] 2521 	nop	
      000963 00               [12] 2522 	nop	
      000964 00               [12] 2523 	nop	
      000965 00               [12] 2524 	nop	
      000966 00               [12] 2525 	nop	
      000967 00               [12] 2526 	nop	
      000968 00               [12] 2527 	nop	
      000969 00               [12] 2528 	nop	
      00096A 00               [12] 2529 	nop	
      00096B 00               [12] 2530 	nop	
      00096C 00               [12] 2531 	nop	
      00096D 00               [12] 2532 	nop	
      00096E 00               [12] 2533 	nop	
      00096F 00               [12] 2534 	nop	
      000970 00               [12] 2535 	nop	
      000971 00               [12] 2536 	nop	
      000972 00               [12] 2537 	nop	
      000973 00               [12] 2538 	nop	
      000974 00               [12] 2539 	nop	
      000975 00               [12] 2540 	nop	
      000976 00               [12] 2541 	nop	
      000977 00               [12] 2542 	nop	
      000978 00               [12] 2543 	nop	
      000979 00               [12] 2544 	nop	
                                   2545 ;	assignBit
      00097A D2 97            [12] 2546 	setb	_P1_7
      00097C 00               [12] 2547 	nop	
      00097D 00               [12] 2548 	nop	
      00097E 80 43            [24] 2549 	sjmp	00139$
      000980                       2550 00138$:
                                   2551 ;	assignBit
      000980 C2 97            [12] 2552 	clr	_P1_7
      000982 00               [12] 2553 	nop	
      000983 00               [12] 2554 	nop	
      000984 00               [12] 2555 	nop	
      000985 00               [12] 2556 	nop	
      000986 00               [12] 2557 	nop	
      000987 00               [12] 2558 	nop	
      000988 00               [12] 2559 	nop	
      000989 00               [12] 2560 	nop	
      00098A 00               [12] 2561 	nop	
      00098B 00               [12] 2562 	nop	
      00098C 00               [12] 2563 	nop	
      00098D 00               [12] 2564 	nop	
      00098E 00               [12] 2565 	nop	
      00098F 00               [12] 2566 	nop	
      000990 00               [12] 2567 	nop	
      000991 00               [12] 2568 	nop	
      000992 00               [12] 2569 	nop	
      000993 00               [12] 2570 	nop	
      000994 00               [12] 2571 	nop	
      000995 00               [12] 2572 	nop	
      000996 00               [12] 2573 	nop	
      000997 00               [12] 2574 	nop	
      000998 00               [12] 2575 	nop	
      000999 00               [12] 2576 	nop	
      00099A 00               [12] 2577 	nop	
      00099B 00               [12] 2578 	nop	
      00099C 00               [12] 2579 	nop	
                                   2580 ;	assignBit
      00099D D2 97            [12] 2581 	setb	_P1_7
      00099F 00               [12] 2582 	nop	
      0009A0 00               [12] 2583 	nop	
      0009A1 00               [12] 2584 	nop	
      0009A2 00               [12] 2585 	nop	
      0009A3 00               [12] 2586 	nop	
      0009A4 00               [12] 2587 	nop	
      0009A5 00               [12] 2588 	nop	
      0009A6 00               [12] 2589 	nop	
      0009A7 00               [12] 2590 	nop	
      0009A8 00               [12] 2591 	nop	
      0009A9 00               [12] 2592 	nop	
      0009AA 00               [12] 2593 	nop	
      0009AB 00               [12] 2594 	nop	
      0009AC 00               [12] 2595 	nop	
      0009AD 00               [12] 2596 	nop	
      0009AE 00               [12] 2597 	nop	
      0009AF 00               [12] 2598 	nop	
      0009B0 00               [12] 2599 	nop	
      0009B1 00               [12] 2600 	nop	
      0009B2 00               [12] 2601 	nop	
      0009B3 00               [12] 2602 	nop	
      0009B4 00               [12] 2603 	nop	
      0009B5 00               [12] 2604 	nop	
      0009B6 00               [12] 2605 	nop	
      0009B7 00               [12] 2606 	nop	
      0009B8 00               [12] 2607 	nop	
      0009B9 00               [12] 2608 	nop	
      0009BA 00               [12] 2609 	nop	
      0009BB 00               [12] 2610 	nop	
      0009BC 00               [12] 2611 	nop	
      0009BD 00               [12] 2612 	nop	
      0009BE 00               [12] 2613 	nop	
      0009BF 00               [12] 2614 	nop	
      0009C0 00               [12] 2615 	nop	
      0009C1 00               [12] 2616 	nop	
      0009C2 00               [12] 2617 	nop	
      0009C3                       2618 00139$:
                                   2619 ;	../dshot.c:126: SEND_BIT(frame, 0x0004);
      0009C3 EE               [12] 2620 	mov	a,r6
      0009C4 30 E2 40         [24] 2621 	jnb	acc.2,00141$
                                   2622 ;	assignBit
      0009C7 C2 97            [12] 2623 	clr	_P1_7
      0009C9 00               [12] 2624 	nop	
      0009CA 00               [12] 2625 	nop	
      0009CB 00               [12] 2626 	nop	
      0009CC 00               [12] 2627 	nop	
      0009CD 00               [12] 2628 	nop	
      0009CE 00               [12] 2629 	nop	
      0009CF 00               [12] 2630 	nop	
      0009D0 00               [12] 2631 	nop	
      0009D1 00               [12] 2632 	nop	
      0009D2 00               [12] 2633 	nop	
      0009D3 00               [12] 2634 	nop	
      0009D4 00               [12] 2635 	nop	
      0009D5 00               [12] 2636 	nop	
      0009D6 00               [12] 2637 	nop	
      0009D7 00               [12] 2638 	nop	
      0009D8 00               [12] 2639 	nop	
      0009D9 00               [12] 2640 	nop	
      0009DA 00               [12] 2641 	nop	
      0009DB 00               [12] 2642 	nop	
      0009DC 00               [12] 2643 	nop	
      0009DD 00               [12] 2644 	nop	
      0009DE 00               [12] 2645 	nop	
      0009DF 00               [12] 2646 	nop	
      0009E0 00               [12] 2647 	nop	
      0009E1 00               [12] 2648 	nop	
      0009E2 00               [12] 2649 	nop	
      0009E3 00               [12] 2650 	nop	
      0009E4 00               [12] 2651 	nop	
      0009E5 00               [12] 2652 	nop	
      0009E6 00               [12] 2653 	nop	
      0009E7 00               [12] 2654 	nop	
      0009E8 00               [12] 2655 	nop	
      0009E9 00               [12] 2656 	nop	
      0009EA 00               [12] 2657 	nop	
      0009EB 00               [12] 2658 	nop	
      0009EC 00               [12] 2659 	nop	
      0009ED 00               [12] 2660 	nop	
      0009EE 00               [12] 2661 	nop	
      0009EF 00               [12] 2662 	nop	
      0009F0 00               [12] 2663 	nop	
      0009F1 00               [12] 2664 	nop	
      0009F2 00               [12] 2665 	nop	
      0009F3 00               [12] 2666 	nop	
      0009F4 00               [12] 2667 	nop	
      0009F5 00               [12] 2668 	nop	
      0009F6 00               [12] 2669 	nop	
      0009F7 00               [12] 2670 	nop	
      0009F8 00               [12] 2671 	nop	
      0009F9 00               [12] 2672 	nop	
      0009FA 00               [12] 2673 	nop	
      0009FB 00               [12] 2674 	nop	
      0009FC 00               [12] 2675 	nop	
      0009FD 00               [12] 2676 	nop	
      0009FE 00               [12] 2677 	nop	
      0009FF 00               [12] 2678 	nop	
      000A00 00               [12] 2679 	nop	
                                   2680 ;	assignBit
      000A01 D2 97            [12] 2681 	setb	_P1_7
      000A03 00               [12] 2682 	nop	
      000A04 00               [12] 2683 	nop	
      000A05 80 43            [24] 2684 	sjmp	00142$
      000A07                       2685 00141$:
                                   2686 ;	assignBit
      000A07 C2 97            [12] 2687 	clr	_P1_7
      000A09 00               [12] 2688 	nop	
      000A0A 00               [12] 2689 	nop	
      000A0B 00               [12] 2690 	nop	
      000A0C 00               [12] 2691 	nop	
      000A0D 00               [12] 2692 	nop	
      000A0E 00               [12] 2693 	nop	
      000A0F 00               [12] 2694 	nop	
      000A10 00               [12] 2695 	nop	
      000A11 00               [12] 2696 	nop	
      000A12 00               [12] 2697 	nop	
      000A13 00               [12] 2698 	nop	
      000A14 00               [12] 2699 	nop	
      000A15 00               [12] 2700 	nop	
      000A16 00               [12] 2701 	nop	
      000A17 00               [12] 2702 	nop	
      000A18 00               [12] 2703 	nop	
      000A19 00               [12] 2704 	nop	
      000A1A 00               [12] 2705 	nop	
      000A1B 00               [12] 2706 	nop	
      000A1C 00               [12] 2707 	nop	
      000A1D 00               [12] 2708 	nop	
      000A1E 00               [12] 2709 	nop	
      000A1F 00               [12] 2710 	nop	
      000A20 00               [12] 2711 	nop	
      000A21 00               [12] 2712 	nop	
      000A22 00               [12] 2713 	nop	
      000A23 00               [12] 2714 	nop	
                                   2715 ;	assignBit
      000A24 D2 97            [12] 2716 	setb	_P1_7
      000A26 00               [12] 2717 	nop	
      000A27 00               [12] 2718 	nop	
      000A28 00               [12] 2719 	nop	
      000A29 00               [12] 2720 	nop	
      000A2A 00               [12] 2721 	nop	
      000A2B 00               [12] 2722 	nop	
      000A2C 00               [12] 2723 	nop	
      000A2D 00               [12] 2724 	nop	
      000A2E 00               [12] 2725 	nop	
      000A2F 00               [12] 2726 	nop	
      000A30 00               [12] 2727 	nop	
      000A31 00               [12] 2728 	nop	
      000A32 00               [12] 2729 	nop	
      000A33 00               [12] 2730 	nop	
      000A34 00               [12] 2731 	nop	
      000A35 00               [12] 2732 	nop	
      000A36 00               [12] 2733 	nop	
      000A37 00               [12] 2734 	nop	
      000A38 00               [12] 2735 	nop	
      000A39 00               [12] 2736 	nop	
      000A3A 00               [12] 2737 	nop	
      000A3B 00               [12] 2738 	nop	
      000A3C 00               [12] 2739 	nop	
      000A3D 00               [12] 2740 	nop	
      000A3E 00               [12] 2741 	nop	
      000A3F 00               [12] 2742 	nop	
      000A40 00               [12] 2743 	nop	
      000A41 00               [12] 2744 	nop	
      000A42 00               [12] 2745 	nop	
      000A43 00               [12] 2746 	nop	
      000A44 00               [12] 2747 	nop	
      000A45 00               [12] 2748 	nop	
      000A46 00               [12] 2749 	nop	
      000A47 00               [12] 2750 	nop	
      000A48 00               [12] 2751 	nop	
      000A49 00               [12] 2752 	nop	
      000A4A                       2753 00142$:
                                   2754 ;	../dshot.c:127: SEND_BIT(frame, 0x0002);
      000A4A EE               [12] 2755 	mov	a,r6
      000A4B 30 E1 40         [24] 2756 	jnb	acc.1,00144$
                                   2757 ;	assignBit
      000A4E C2 97            [12] 2758 	clr	_P1_7
      000A50 00               [12] 2759 	nop	
      000A51 00               [12] 2760 	nop	
      000A52 00               [12] 2761 	nop	
      000A53 00               [12] 2762 	nop	
      000A54 00               [12] 2763 	nop	
      000A55 00               [12] 2764 	nop	
      000A56 00               [12] 2765 	nop	
      000A57 00               [12] 2766 	nop	
      000A58 00               [12] 2767 	nop	
      000A59 00               [12] 2768 	nop	
      000A5A 00               [12] 2769 	nop	
      000A5B 00               [12] 2770 	nop	
      000A5C 00               [12] 2771 	nop	
      000A5D 00               [12] 2772 	nop	
      000A5E 00               [12] 2773 	nop	
      000A5F 00               [12] 2774 	nop	
      000A60 00               [12] 2775 	nop	
      000A61 00               [12] 2776 	nop	
      000A62 00               [12] 2777 	nop	
      000A63 00               [12] 2778 	nop	
      000A64 00               [12] 2779 	nop	
      000A65 00               [12] 2780 	nop	
      000A66 00               [12] 2781 	nop	
      000A67 00               [12] 2782 	nop	
      000A68 00               [12] 2783 	nop	
      000A69 00               [12] 2784 	nop	
      000A6A 00               [12] 2785 	nop	
      000A6B 00               [12] 2786 	nop	
      000A6C 00               [12] 2787 	nop	
      000A6D 00               [12] 2788 	nop	
      000A6E 00               [12] 2789 	nop	
      000A6F 00               [12] 2790 	nop	
      000A70 00               [12] 2791 	nop	
      000A71 00               [12] 2792 	nop	
      000A72 00               [12] 2793 	nop	
      000A73 00               [12] 2794 	nop	
      000A74 00               [12] 2795 	nop	
      000A75 00               [12] 2796 	nop	
      000A76 00               [12] 2797 	nop	
      000A77 00               [12] 2798 	nop	
      000A78 00               [12] 2799 	nop	
      000A79 00               [12] 2800 	nop	
      000A7A 00               [12] 2801 	nop	
      000A7B 00               [12] 2802 	nop	
      000A7C 00               [12] 2803 	nop	
      000A7D 00               [12] 2804 	nop	
      000A7E 00               [12] 2805 	nop	
      000A7F 00               [12] 2806 	nop	
      000A80 00               [12] 2807 	nop	
      000A81 00               [12] 2808 	nop	
      000A82 00               [12] 2809 	nop	
      000A83 00               [12] 2810 	nop	
      000A84 00               [12] 2811 	nop	
      000A85 00               [12] 2812 	nop	
      000A86 00               [12] 2813 	nop	
      000A87 00               [12] 2814 	nop	
                                   2815 ;	assignBit
      000A88 D2 97            [12] 2816 	setb	_P1_7
      000A8A 00               [12] 2817 	nop	
      000A8B 00               [12] 2818 	nop	
      000A8C 80 43            [24] 2819 	sjmp	00145$
      000A8E                       2820 00144$:
                                   2821 ;	assignBit
      000A8E C2 97            [12] 2822 	clr	_P1_7
      000A90 00               [12] 2823 	nop	
      000A91 00               [12] 2824 	nop	
      000A92 00               [12] 2825 	nop	
      000A93 00               [12] 2826 	nop	
      000A94 00               [12] 2827 	nop	
      000A95 00               [12] 2828 	nop	
      000A96 00               [12] 2829 	nop	
      000A97 00               [12] 2830 	nop	
      000A98 00               [12] 2831 	nop	
      000A99 00               [12] 2832 	nop	
      000A9A 00               [12] 2833 	nop	
      000A9B 00               [12] 2834 	nop	
      000A9C 00               [12] 2835 	nop	
      000A9D 00               [12] 2836 	nop	
      000A9E 00               [12] 2837 	nop	
      000A9F 00               [12] 2838 	nop	
      000AA0 00               [12] 2839 	nop	
      000AA1 00               [12] 2840 	nop	
      000AA2 00               [12] 2841 	nop	
      000AA3 00               [12] 2842 	nop	
      000AA4 00               [12] 2843 	nop	
      000AA5 00               [12] 2844 	nop	
      000AA6 00               [12] 2845 	nop	
      000AA7 00               [12] 2846 	nop	
      000AA8 00               [12] 2847 	nop	
      000AA9 00               [12] 2848 	nop	
      000AAA 00               [12] 2849 	nop	
                                   2850 ;	assignBit
      000AAB D2 97            [12] 2851 	setb	_P1_7
      000AAD 00               [12] 2852 	nop	
      000AAE 00               [12] 2853 	nop	
      000AAF 00               [12] 2854 	nop	
      000AB0 00               [12] 2855 	nop	
      000AB1 00               [12] 2856 	nop	
      000AB2 00               [12] 2857 	nop	
      000AB3 00               [12] 2858 	nop	
      000AB4 00               [12] 2859 	nop	
      000AB5 00               [12] 2860 	nop	
      000AB6 00               [12] 2861 	nop	
      000AB7 00               [12] 2862 	nop	
      000AB8 00               [12] 2863 	nop	
      000AB9 00               [12] 2864 	nop	
      000ABA 00               [12] 2865 	nop	
      000ABB 00               [12] 2866 	nop	
      000ABC 00               [12] 2867 	nop	
      000ABD 00               [12] 2868 	nop	
      000ABE 00               [12] 2869 	nop	
      000ABF 00               [12] 2870 	nop	
      000AC0 00               [12] 2871 	nop	
      000AC1 00               [12] 2872 	nop	
      000AC2 00               [12] 2873 	nop	
      000AC3 00               [12] 2874 	nop	
      000AC4 00               [12] 2875 	nop	
      000AC5 00               [12] 2876 	nop	
      000AC6 00               [12] 2877 	nop	
      000AC7 00               [12] 2878 	nop	
      000AC8 00               [12] 2879 	nop	
      000AC9 00               [12] 2880 	nop	
      000ACA 00               [12] 2881 	nop	
      000ACB 00               [12] 2882 	nop	
      000ACC 00               [12] 2883 	nop	
      000ACD 00               [12] 2884 	nop	
      000ACE 00               [12] 2885 	nop	
      000ACF 00               [12] 2886 	nop	
      000AD0 00               [12] 2887 	nop	
      000AD1                       2888 00145$:
                                   2889 ;	../dshot.c:128: SEND_BIT(frame, 0x0001);
      000AD1 EE               [12] 2890 	mov	a,r6
      000AD2 30 E0 40         [24] 2891 	jnb	acc.0,00147$
                                   2892 ;	assignBit
      000AD5 C2 97            [12] 2893 	clr	_P1_7
      000AD7 00               [12] 2894 	nop	
      000AD8 00               [12] 2895 	nop	
      000AD9 00               [12] 2896 	nop	
      000ADA 00               [12] 2897 	nop	
      000ADB 00               [12] 2898 	nop	
      000ADC 00               [12] 2899 	nop	
      000ADD 00               [12] 2900 	nop	
      000ADE 00               [12] 2901 	nop	
      000ADF 00               [12] 2902 	nop	
      000AE0 00               [12] 2903 	nop	
      000AE1 00               [12] 2904 	nop	
      000AE2 00               [12] 2905 	nop	
      000AE3 00               [12] 2906 	nop	
      000AE4 00               [12] 2907 	nop	
      000AE5 00               [12] 2908 	nop	
      000AE6 00               [12] 2909 	nop	
      000AE7 00               [12] 2910 	nop	
      000AE8 00               [12] 2911 	nop	
      000AE9 00               [12] 2912 	nop	
      000AEA 00               [12] 2913 	nop	
      000AEB 00               [12] 2914 	nop	
      000AEC 00               [12] 2915 	nop	
      000AED 00               [12] 2916 	nop	
      000AEE 00               [12] 2917 	nop	
      000AEF 00               [12] 2918 	nop	
      000AF0 00               [12] 2919 	nop	
      000AF1 00               [12] 2920 	nop	
      000AF2 00               [12] 2921 	nop	
      000AF3 00               [12] 2922 	nop	
      000AF4 00               [12] 2923 	nop	
      000AF5 00               [12] 2924 	nop	
      000AF6 00               [12] 2925 	nop	
      000AF7 00               [12] 2926 	nop	
      000AF8 00               [12] 2927 	nop	
      000AF9 00               [12] 2928 	nop	
      000AFA 00               [12] 2929 	nop	
      000AFB 00               [12] 2930 	nop	
      000AFC 00               [12] 2931 	nop	
      000AFD 00               [12] 2932 	nop	
      000AFE 00               [12] 2933 	nop	
      000AFF 00               [12] 2934 	nop	
      000B00 00               [12] 2935 	nop	
      000B01 00               [12] 2936 	nop	
      000B02 00               [12] 2937 	nop	
      000B03 00               [12] 2938 	nop	
      000B04 00               [12] 2939 	nop	
      000B05 00               [12] 2940 	nop	
      000B06 00               [12] 2941 	nop	
      000B07 00               [12] 2942 	nop	
      000B08 00               [12] 2943 	nop	
      000B09 00               [12] 2944 	nop	
      000B0A 00               [12] 2945 	nop	
      000B0B 00               [12] 2946 	nop	
      000B0C 00               [12] 2947 	nop	
      000B0D 00               [12] 2948 	nop	
      000B0E 00               [12] 2949 	nop	
                                   2950 ;	assignBit
      000B0F D2 97            [12] 2951 	setb	_P1_7
      000B11 00               [12] 2952 	nop	
      000B12 00               [12] 2953 	nop	
      000B13 80 43            [24] 2954 	sjmp	00148$
      000B15                       2955 00147$:
                                   2956 ;	assignBit
      000B15 C2 97            [12] 2957 	clr	_P1_7
      000B17 00               [12] 2958 	nop	
      000B18 00               [12] 2959 	nop	
      000B19 00               [12] 2960 	nop	
      000B1A 00               [12] 2961 	nop	
      000B1B 00               [12] 2962 	nop	
      000B1C 00               [12] 2963 	nop	
      000B1D 00               [12] 2964 	nop	
      000B1E 00               [12] 2965 	nop	
      000B1F 00               [12] 2966 	nop	
      000B20 00               [12] 2967 	nop	
      000B21 00               [12] 2968 	nop	
      000B22 00               [12] 2969 	nop	
      000B23 00               [12] 2970 	nop	
      000B24 00               [12] 2971 	nop	
      000B25 00               [12] 2972 	nop	
      000B26 00               [12] 2973 	nop	
      000B27 00               [12] 2974 	nop	
      000B28 00               [12] 2975 	nop	
      000B29 00               [12] 2976 	nop	
      000B2A 00               [12] 2977 	nop	
      000B2B 00               [12] 2978 	nop	
      000B2C 00               [12] 2979 	nop	
      000B2D 00               [12] 2980 	nop	
      000B2E 00               [12] 2981 	nop	
      000B2F 00               [12] 2982 	nop	
      000B30 00               [12] 2983 	nop	
      000B31 00               [12] 2984 	nop	
                                   2985 ;	assignBit
      000B32 D2 97            [12] 2986 	setb	_P1_7
      000B34 00               [12] 2987 	nop	
      000B35 00               [12] 2988 	nop	
      000B36 00               [12] 2989 	nop	
      000B37 00               [12] 2990 	nop	
      000B38 00               [12] 2991 	nop	
      000B39 00               [12] 2992 	nop	
      000B3A 00               [12] 2993 	nop	
      000B3B 00               [12] 2994 	nop	
      000B3C 00               [12] 2995 	nop	
      000B3D 00               [12] 2996 	nop	
      000B3E 00               [12] 2997 	nop	
      000B3F 00               [12] 2998 	nop	
      000B40 00               [12] 2999 	nop	
      000B41 00               [12] 3000 	nop	
      000B42 00               [12] 3001 	nop	
      000B43 00               [12] 3002 	nop	
      000B44 00               [12] 3003 	nop	
      000B45 00               [12] 3004 	nop	
      000B46 00               [12] 3005 	nop	
      000B47 00               [12] 3006 	nop	
      000B48 00               [12] 3007 	nop	
      000B49 00               [12] 3008 	nop	
      000B4A 00               [12] 3009 	nop	
      000B4B 00               [12] 3010 	nop	
      000B4C 00               [12] 3011 	nop	
      000B4D 00               [12] 3012 	nop	
      000B4E 00               [12] 3013 	nop	
      000B4F 00               [12] 3014 	nop	
      000B50 00               [12] 3015 	nop	
      000B51 00               [12] 3016 	nop	
      000B52 00               [12] 3017 	nop	
      000B53 00               [12] 3018 	nop	
      000B54 00               [12] 3019 	nop	
      000B55 00               [12] 3020 	nop	
      000B56 00               [12] 3021 	nop	
      000B57 00               [12] 3022 	nop	
      000B58                       3023 00148$:
                                   3024 ;	../dshot.c:129: EA = 1;
                                   3025 ;	assignBit
      000B58 D2 AF            [12] 3026 	setb	_EA
                                   3027 ;	../dshot.c:130: }
      000B5A 22               [24] 3028 	ret
                                   3029 ;------------------------------------------------------------
                                   3030 ;Allocation info for local variables in function 'dshot_tel_read_raw21'
                                   3031 ;------------------------------------------------------------
                                   3032 ;timeout       Allocated to registers r4 
                                   3033 ;b2            Allocated to registers r7 
                                   3034 ;b1            Allocated to registers r6 
                                   3035 ;b0            Allocated with name '_dshot_tel_read_raw21_b0_10000_130'
                                   3036 ;------------------------------------------------------------
                                   3037 ;	../dshot.c:132: uint32_t dshot_tel_read_raw21(void)
                                   3038 ;	-----------------------------------------
                                   3039 ;	 function dshot_tel_read_raw21
                                   3040 ;	-----------------------------------------
      000B5B                       3041 _dshot_tel_read_raw21:
                                   3042 ;	../dshot.c:135: uint8_t b2 = 0, b1 = 0, b0 = 0;
      000B5B 7F 00            [12] 3043 	mov	r7,#0x00
      000B5D 7E 00            [12] 3044 	mov	r6,#0x00
      000B5F 8F 10            [24] 3045 	mov	_dshot_tel_read_raw21_b0_10000_130,r7
                                   3046 ;	../dshot.c:137: EA = 0;
                                   3047 ;	assignBit
      000B61 C2 AF            [12] 3048 	clr	_EA
                                   3049 ;	../dshot.c:138: WAIT_17us(); // known minimum delay
      000B63 00               [12] 3050 	nop	
      000B64 00               [12] 3051 	nop	
      000B65 00               [12] 3052 	nop	
      000B66 00               [12] 3053 	nop	
      000B67 00               [12] 3054 	nop	
      000B68 00               [12] 3055 	nop	
      000B69 00               [12] 3056 	nop	
      000B6A 00               [12] 3057 	nop	
      000B6B 00               [12] 3058 	nop	
      000B6C 00               [12] 3059 	nop	
      000B6D 00               [12] 3060 	nop	
      000B6E 00               [12] 3061 	nop	
      000B6F 00               [12] 3062 	nop	
      000B70 00               [12] 3063 	nop	
      000B71 00               [12] 3064 	nop	
      000B72 00               [12] 3065 	nop	
      000B73 00               [12] 3066 	nop	
      000B74 00               [12] 3067 	nop	
      000B75 00               [12] 3068 	nop	
      000B76 00               [12] 3069 	nop	
      000B77 00               [12] 3070 	nop	
      000B78 00               [12] 3071 	nop	
      000B79 00               [12] 3072 	nop	
      000B7A 00               [12] 3073 	nop	
      000B7B 00               [12] 3074 	nop	
      000B7C 00               [12] 3075 	nop	
      000B7D 00               [12] 3076 	nop	
      000B7E 00               [12] 3077 	nop	
      000B7F 00               [12] 3078 	nop	
      000B80 00               [12] 3079 	nop	
      000B81 00               [12] 3080 	nop	
      000B82 00               [12] 3081 	nop	
      000B83 00               [12] 3082 	nop	
      000B84 00               [12] 3083 	nop	
      000B85 00               [12] 3084 	nop	
      000B86 00               [12] 3085 	nop	
      000B87 00               [12] 3086 	nop	
      000B88 00               [12] 3087 	nop	
      000B89 00               [12] 3088 	nop	
      000B8A 00               [12] 3089 	nop	
      000B8B 00               [12] 3090 	nop	
      000B8C 00               [12] 3091 	nop	
      000B8D 00               [12] 3092 	nop	
      000B8E 00               [12] 3093 	nop	
      000B8F 00               [12] 3094 	nop	
      000B90 00               [12] 3095 	nop	
      000B91 00               [12] 3096 	nop	
      000B92 00               [12] 3097 	nop	
      000B93 00               [12] 3098 	nop	
      000B94 00               [12] 3099 	nop	
      000B95 00               [12] 3100 	nop	
      000B96 00               [12] 3101 	nop	
      000B97 00               [12] 3102 	nop	
      000B98 00               [12] 3103 	nop	
      000B99 00               [12] 3104 	nop	
      000B9A 00               [12] 3105 	nop	
      000B9B 00               [12] 3106 	nop	
      000B9C 00               [12] 3107 	nop	
      000B9D 00               [12] 3108 	nop	
      000B9E 00               [12] 3109 	nop	
      000B9F 00               [12] 3110 	nop	
      000BA0 00               [12] 3111 	nop	
      000BA1 00               [12] 3112 	nop	
      000BA2 00               [12] 3113 	nop	
      000BA3 00               [12] 3114 	nop	
      000BA4 00               [12] 3115 	nop	
      000BA5 00               [12] 3116 	nop	
      000BA6 00               [12] 3117 	nop	
      000BA7 00               [12] 3118 	nop	
      000BA8 00               [12] 3119 	nop	
      000BA9 00               [12] 3120 	nop	
      000BAA 00               [12] 3121 	nop	
      000BAB 00               [12] 3122 	nop	
      000BAC 00               [12] 3123 	nop	
      000BAD 00               [12] 3124 	nop	
      000BAE 00               [12] 3125 	nop	
      000BAF 00               [12] 3126 	nop	
      000BB0 00               [12] 3127 	nop	
      000BB1 00               [12] 3128 	nop	
      000BB2 00               [12] 3129 	nop	
      000BB3 00               [12] 3130 	nop	
      000BB4 00               [12] 3131 	nop	
      000BB5 00               [12] 3132 	nop	
      000BB6 00               [12] 3133 	nop	
      000BB7 00               [12] 3134 	nop	
      000BB8 00               [12] 3135 	nop	
      000BB9 00               [12] 3136 	nop	
      000BBA 00               [12] 3137 	nop	
      000BBB 00               [12] 3138 	nop	
      000BBC 00               [12] 3139 	nop	
      000BBD 00               [12] 3140 	nop	
      000BBE 00               [12] 3141 	nop	
      000BBF 00               [12] 3142 	nop	
      000BC0 00               [12] 3143 	nop	
      000BC1 00               [12] 3144 	nop	
      000BC2 00               [12] 3145 	nop	
      000BC3 00               [12] 3146 	nop	
      000BC4 00               [12] 3147 	nop	
      000BC5 00               [12] 3148 	nop	
      000BC6 00               [12] 3149 	nop	
      000BC7 00               [12] 3150 	nop	
      000BC8 00               [12] 3151 	nop	
      000BC9 00               [12] 3152 	nop	
      000BCA 00               [12] 3153 	nop	
      000BCB 00               [12] 3154 	nop	
      000BCC 00               [12] 3155 	nop	
      000BCD 00               [12] 3156 	nop	
      000BCE 00               [12] 3157 	nop	
      000BCF 00               [12] 3158 	nop	
      000BD0 00               [12] 3159 	nop	
      000BD1 00               [12] 3160 	nop	
      000BD2 00               [12] 3161 	nop	
      000BD3 00               [12] 3162 	nop	
      000BD4 00               [12] 3163 	nop	
      000BD5 00               [12] 3164 	nop	
      000BD6 00               [12] 3165 	nop	
      000BD7 00               [12] 3166 	nop	
      000BD8 00               [12] 3167 	nop	
      000BD9 00               [12] 3168 	nop	
      000BDA 00               [12] 3169 	nop	
      000BDB 00               [12] 3170 	nop	
      000BDC 00               [12] 3171 	nop	
      000BDD 00               [12] 3172 	nop	
      000BDE 00               [12] 3173 	nop	
      000BDF 00               [12] 3174 	nop	
      000BE0 00               [12] 3175 	nop	
      000BE1 00               [12] 3176 	nop	
      000BE2 00               [12] 3177 	nop	
      000BE3 00               [12] 3178 	nop	
      000BE4 00               [12] 3179 	nop	
      000BE5 00               [12] 3180 	nop	
      000BE6 00               [12] 3181 	nop	
      000BE7 00               [12] 3182 	nop	
      000BE8 00               [12] 3183 	nop	
      000BE9 00               [12] 3184 	nop	
      000BEA 00               [12] 3185 	nop	
      000BEB 00               [12] 3186 	nop	
      000BEC 00               [12] 3187 	nop	
      000BED 00               [12] 3188 	nop	
      000BEE 00               [12] 3189 	nop	
      000BEF 00               [12] 3190 	nop	
      000BF0 00               [12] 3191 	nop	
      000BF1 00               [12] 3192 	nop	
      000BF2 00               [12] 3193 	nop	
      000BF3 00               [12] 3194 	nop	
      000BF4 00               [12] 3195 	nop	
      000BF5 00               [12] 3196 	nop	
      000BF6 00               [12] 3197 	nop	
      000BF7 00               [12] 3198 	nop	
      000BF8 00               [12] 3199 	nop	
      000BF9 00               [12] 3200 	nop	
      000BFA 00               [12] 3201 	nop	
      000BFB 00               [12] 3202 	nop	
      000BFC 00               [12] 3203 	nop	
      000BFD 00               [12] 3204 	nop	
      000BFE 00               [12] 3205 	nop	
      000BFF 00               [12] 3206 	nop	
      000C00 00               [12] 3207 	nop	
      000C01 00               [12] 3208 	nop	
      000C02 00               [12] 3209 	nop	
      000C03 00               [12] 3210 	nop	
      000C04 00               [12] 3211 	nop	
      000C05 00               [12] 3212 	nop	
      000C06 00               [12] 3213 	nop	
      000C07 00               [12] 3214 	nop	
      000C08 00               [12] 3215 	nop	
      000C09 00               [12] 3216 	nop	
      000C0A 00               [12] 3217 	nop	
      000C0B 00               [12] 3218 	nop	
      000C0C 00               [12] 3219 	nop	
      000C0D 00               [12] 3220 	nop	
      000C0E 00               [12] 3221 	nop	
      000C0F 00               [12] 3222 	nop	
      000C10 00               [12] 3223 	nop	
      000C11 00               [12] 3224 	nop	
      000C12 00               [12] 3225 	nop	
      000C13 00               [12] 3226 	nop	
      000C14 00               [12] 3227 	nop	
      000C15 00               [12] 3228 	nop	
      000C16 00               [12] 3229 	nop	
      000C17 00               [12] 3230 	nop	
      000C18 00               [12] 3231 	nop	
      000C19 00               [12] 3232 	nop	
      000C1A 00               [12] 3233 	nop	
      000C1B 00               [12] 3234 	nop	
      000C1C 00               [12] 3235 	nop	
      000C1D 00               [12] 3236 	nop	
      000C1E 00               [12] 3237 	nop	
      000C1F 00               [12] 3238 	nop	
      000C20 00               [12] 3239 	nop	
      000C21 00               [12] 3240 	nop	
      000C22 00               [12] 3241 	nop	
      000C23 00               [12] 3242 	nop	
      000C24 00               [12] 3243 	nop	
      000C25 00               [12] 3244 	nop	
      000C26 00               [12] 3245 	nop	
      000C27 00               [12] 3246 	nop	
      000C28 00               [12] 3247 	nop	
      000C29 00               [12] 3248 	nop	
      000C2A 00               [12] 3249 	nop	
      000C2B 00               [12] 3250 	nop	
      000C2C 00               [12] 3251 	nop	
      000C2D 00               [12] 3252 	nop	
      000C2E 00               [12] 3253 	nop	
      000C2F 00               [12] 3254 	nop	
      000C30 00               [12] 3255 	nop	
      000C31 00               [12] 3256 	nop	
      000C32 00               [12] 3257 	nop	
      000C33 00               [12] 3258 	nop	
      000C34 00               [12] 3259 	nop	
      000C35 00               [12] 3260 	nop	
      000C36 00               [12] 3261 	nop	
      000C37 00               [12] 3262 	nop	
      000C38 00               [12] 3263 	nop	
      000C39 00               [12] 3264 	nop	
      000C3A 00               [12] 3265 	nop	
      000C3B 00               [12] 3266 	nop	
      000C3C 00               [12] 3267 	nop	
      000C3D 00               [12] 3268 	nop	
      000C3E 00               [12] 3269 	nop	
      000C3F 00               [12] 3270 	nop	
      000C40 00               [12] 3271 	nop	
      000C41 00               [12] 3272 	nop	
      000C42 00               [12] 3273 	nop	
      000C43 00               [12] 3274 	nop	
      000C44 00               [12] 3275 	nop	
      000C45 00               [12] 3276 	nop	
      000C46 00               [12] 3277 	nop	
      000C47 00               [12] 3278 	nop	
      000C48 00               [12] 3279 	nop	
      000C49 00               [12] 3280 	nop	
      000C4A 00               [12] 3281 	nop	
      000C4B 00               [12] 3282 	nop	
      000C4C 00               [12] 3283 	nop	
      000C4D 00               [12] 3284 	nop	
      000C4E 00               [12] 3285 	nop	
      000C4F 00               [12] 3286 	nop	
      000C50 00               [12] 3287 	nop	
      000C51 00               [12] 3288 	nop	
      000C52 00               [12] 3289 	nop	
      000C53 00               [12] 3290 	nop	
      000C54 00               [12] 3291 	nop	
      000C55 00               [12] 3292 	nop	
      000C56 00               [12] 3293 	nop	
      000C57 00               [12] 3294 	nop	
      000C58 00               [12] 3295 	nop	
      000C59 00               [12] 3296 	nop	
      000C5A 00               [12] 3297 	nop	
      000C5B 00               [12] 3298 	nop	
      000C5C 00               [12] 3299 	nop	
      000C5D 00               [12] 3300 	nop	
      000C5E 00               [12] 3301 	nop	
      000C5F 00               [12] 3302 	nop	
      000C60 00               [12] 3303 	nop	
      000C61 00               [12] 3304 	nop	
      000C62 00               [12] 3305 	nop	
      000C63 00               [12] 3306 	nop	
      000C64 00               [12] 3307 	nop	
      000C65 00               [12] 3308 	nop	
      000C66 00               [12] 3309 	nop	
      000C67 00               [12] 3310 	nop	
      000C68 00               [12] 3311 	nop	
      000C69 00               [12] 3312 	nop	
      000C6A 00               [12] 3313 	nop	
      000C6B 00               [12] 3314 	nop	
      000C6C 00               [12] 3315 	nop	
      000C6D 00               [12] 3316 	nop	
      000C6E 00               [12] 3317 	nop	
      000C6F 00               [12] 3318 	nop	
      000C70 00               [12] 3319 	nop	
      000C71 00               [12] 3320 	nop	
      000C72 00               [12] 3321 	nop	
      000C73 00               [12] 3322 	nop	
      000C74 00               [12] 3323 	nop	
      000C75 00               [12] 3324 	nop	
      000C76 00               [12] 3325 	nop	
      000C77 00               [12] 3326 	nop	
      000C78 00               [12] 3327 	nop	
      000C79 00               [12] 3328 	nop	
      000C7A 00               [12] 3329 	nop	
      000C7B 00               [12] 3330 	nop	
      000C7C 00               [12] 3331 	nop	
      000C7D 00               [12] 3332 	nop	
      000C7E 00               [12] 3333 	nop	
      000C7F 00               [12] 3334 	nop	
      000C80 00               [12] 3335 	nop	
      000C81 00               [12] 3336 	nop	
      000C82 00               [12] 3337 	nop	
      000C83 00               [12] 3338 	nop	
      000C84 00               [12] 3339 	nop	
      000C85 00               [12] 3340 	nop	
      000C86 00               [12] 3341 	nop	
      000C87 00               [12] 3342 	nop	
      000C88 00               [12] 3343 	nop	
      000C89 00               [12] 3344 	nop	
      000C8A 00               [12] 3345 	nop	
      000C8B 00               [12] 3346 	nop	
      000C8C 00               [12] 3347 	nop	
      000C8D 00               [12] 3348 	nop	
      000C8E 00               [12] 3349 	nop	
      000C8F 00               [12] 3350 	nop	
      000C90 00               [12] 3351 	nop	
      000C91 00               [12] 3352 	nop	
      000C92 00               [12] 3353 	nop	
      000C93 00               [12] 3354 	nop	
      000C94 00               [12] 3355 	nop	
      000C95 00               [12] 3356 	nop	
      000C96 00               [12] 3357 	nop	
      000C97 00               [12] 3358 	nop	
      000C98 00               [12] 3359 	nop	
      000C99 00               [12] 3360 	nop	
      000C9A 00               [12] 3361 	nop	
      000C9B 00               [12] 3362 	nop	
      000C9C 00               [12] 3363 	nop	
      000C9D 00               [12] 3364 	nop	
      000C9E 00               [12] 3365 	nop	
      000C9F 00               [12] 3366 	nop	
      000CA0 00               [12] 3367 	nop	
      000CA1 00               [12] 3368 	nop	
      000CA2 00               [12] 3369 	nop	
      000CA3 00               [12] 3370 	nop	
      000CA4 00               [12] 3371 	nop	
      000CA5 00               [12] 3372 	nop	
      000CA6 00               [12] 3373 	nop	
      000CA7 00               [12] 3374 	nop	
      000CA8 00               [12] 3375 	nop	
      000CA9 00               [12] 3376 	nop	
      000CAA 00               [12] 3377 	nop	
      000CAB 00               [12] 3378 	nop	
      000CAC 00               [12] 3379 	nop	
      000CAD 00               [12] 3380 	nop	
      000CAE 00               [12] 3381 	nop	
      000CAF 00               [12] 3382 	nop	
      000CB0 00               [12] 3383 	nop	
      000CB1 00               [12] 3384 	nop	
      000CB2 00               [12] 3385 	nop	
      000CB3 00               [12] 3386 	nop	
      000CB4 00               [12] 3387 	nop	
      000CB5 00               [12] 3388 	nop	
      000CB6 00               [12] 3389 	nop	
      000CB7 00               [12] 3390 	nop	
      000CB8 00               [12] 3391 	nop	
      000CB9 00               [12] 3392 	nop	
      000CBA 00               [12] 3393 	nop	
      000CBB 00               [12] 3394 	nop	
      000CBC 00               [12] 3395 	nop	
      000CBD 00               [12] 3396 	nop	
      000CBE 00               [12] 3397 	nop	
      000CBF 00               [12] 3398 	nop	
      000CC0 00               [12] 3399 	nop	
      000CC1 00               [12] 3400 	nop	
      000CC2 00               [12] 3401 	nop	
      000CC3 00               [12] 3402 	nop	
      000CC4 00               [12] 3403 	nop	
      000CC5 00               [12] 3404 	nop	
      000CC6 00               [12] 3405 	nop	
      000CC7 00               [12] 3406 	nop	
      000CC8 00               [12] 3407 	nop	
      000CC9 00               [12] 3408 	nop	
      000CCA 00               [12] 3409 	nop	
      000CCB 00               [12] 3410 	nop	
      000CCC 00               [12] 3411 	nop	
      000CCD 00               [12] 3412 	nop	
      000CCE 00               [12] 3413 	nop	
      000CCF 00               [12] 3414 	nop	
      000CD0 00               [12] 3415 	nop	
      000CD1 00               [12] 3416 	nop	
      000CD2 00               [12] 3417 	nop	
      000CD3 00               [12] 3418 	nop	
      000CD4 00               [12] 3419 	nop	
      000CD5 00               [12] 3420 	nop	
      000CD6 00               [12] 3421 	nop	
      000CD7 00               [12] 3422 	nop	
      000CD8 00               [12] 3423 	nop	
      000CD9 00               [12] 3424 	nop	
      000CDA 00               [12] 3425 	nop	
      000CDB 00               [12] 3426 	nop	
      000CDC 00               [12] 3427 	nop	
      000CDD 00               [12] 3428 	nop	
      000CDE 00               [12] 3429 	nop	
      000CDF 00               [12] 3430 	nop	
      000CE0 00               [12] 3431 	nop	
      000CE1 00               [12] 3432 	nop	
      000CE2 00               [12] 3433 	nop	
      000CE3 00               [12] 3434 	nop	
      000CE4 00               [12] 3435 	nop	
      000CE5 00               [12] 3436 	nop	
      000CE6 00               [12] 3437 	nop	
      000CE7 00               [12] 3438 	nop	
      000CE8 00               [12] 3439 	nop	
      000CE9 00               [12] 3440 	nop	
      000CEA 00               [12] 3441 	nop	
      000CEB 00               [12] 3442 	nop	
      000CEC 00               [12] 3443 	nop	
      000CED 00               [12] 3444 	nop	
      000CEE 00               [12] 3445 	nop	
      000CEF 00               [12] 3446 	nop	
      000CF0 00               [12] 3447 	nop	
      000CF1 00               [12] 3448 	nop	
      000CF2 00               [12] 3449 	nop	
                                   3450 ;	../dshot.c:141: while (RX_PIN && --timeout)
      000CF3 7C FF            [12] 3451 	mov	r4,#0xff
      000CF5                       3452 00102$:
      000CF5 30 97 02         [24] 3453 	jnb	_P1_7,00104$
      000CF8 DC FB            [24] 3454 	djnz	r4,00102$
      000CFA                       3455 00104$:
                                   3456 ;	../dshot.c:144: if (timeout == 0)
      000CFA EC               [12] 3457 	mov	a,r4
      000CFB 70 09            [24] 3458 	jnz	00106$
                                   3459 ;	../dshot.c:146: EA = 1;
                                   3460 ;	assignBit
      000CFD D2 AF            [12] 3461 	setb	_EA
                                   3462 ;	../dshot.c:147: return 0;
      000CFF 90 00 00         [24] 3463 	mov	dptr,#0x0000
      000D02 E4               [12] 3464 	clr	a
      000D03 F5 F0            [12] 3465 	mov	b,a
      000D05 22               [24] 3466 	ret
      000D06                       3467 00106$:
                                   3468 ;	../dshot.c:151: NOP_TEL_HALF();
      000D06 00               [12] 3469 	nop	
      000D07 00               [12] 3470 	nop	
      000D08 00               [12] 3471 	nop	
      000D09 00               [12] 3472 	nop	
      000D0A 00               [12] 3473 	nop	
      000D0B 00               [12] 3474 	nop	
      000D0C 00               [12] 3475 	nop	
      000D0D 00               [12] 3476 	nop	
      000D0E 00               [12] 3477 	nop	
      000D0F 00               [12] 3478 	nop	
      000D10 00               [12] 3479 	nop	
      000D11 00               [12] 3480 	nop	
      000D12 00               [12] 3481 	nop	
      000D13 00               [12] 3482 	nop	
                                   3483 ;	../dshot.c:155: SAMPLE_BIT(b2, 0x10);
      000D14 30 97 02         [24] 3484 	jnb	_P1_7,00108$
      000D17 7F 10            [12] 3485 	mov	r7,#0x10
      000D19                       3486 00108$:
      000D19 00               [12] 3487 	nop	
      000D1A 00               [12] 3488 	nop	
      000D1B 00               [12] 3489 	nop	
      000D1C 00               [12] 3490 	nop	
      000D1D 00               [12] 3491 	nop	
      000D1E 00               [12] 3492 	nop	
      000D1F 00               [12] 3493 	nop	
      000D20 00               [12] 3494 	nop	
      000D21 00               [12] 3495 	nop	
      000D22 00               [12] 3496 	nop	
      000D23 00               [12] 3497 	nop	
      000D24 00               [12] 3498 	nop	
      000D25 00               [12] 3499 	nop	
      000D26 00               [12] 3500 	nop	
      000D27 00               [12] 3501 	nop	
      000D28 00               [12] 3502 	nop	
      000D29 00               [12] 3503 	nop	
      000D2A 00               [12] 3504 	nop	
      000D2B 00               [12] 3505 	nop	
      000D2C 00               [12] 3506 	nop	
      000D2D 00               [12] 3507 	nop	
      000D2E 00               [12] 3508 	nop	
      000D2F 00               [12] 3509 	nop	
      000D30 00               [12] 3510 	nop	
      000D31 00               [12] 3511 	nop	
      000D32 00               [12] 3512 	nop	
      000D33 00               [12] 3513 	nop	
      000D34 00               [12] 3514 	nop	
      000D35 00               [12] 3515 	nop	
      000D36 00               [12] 3516 	nop	
      000D37 00               [12] 3517 	nop	
      000D38 00               [12] 3518 	nop	
      000D39 00               [12] 3519 	nop	
      000D3A 00               [12] 3520 	nop	
      000D3B 00               [12] 3521 	nop	
      000D3C 00               [12] 3522 	nop	
      000D3D 00               [12] 3523 	nop	
      000D3E 00               [12] 3524 	nop	
      000D3F 00               [12] 3525 	nop	
      000D40 00               [12] 3526 	nop	
      000D41 00               [12] 3527 	nop	
      000D42 00               [12] 3528 	nop	
      000D43 00               [12] 3529 	nop	
      000D44 00               [12] 3530 	nop	
      000D45 00               [12] 3531 	nop	
      000D46 00               [12] 3532 	nop	
      000D47 00               [12] 3533 	nop	
      000D48 00               [12] 3534 	nop	
                                   3535 ;	../dshot.c:156: SAMPLE_BIT(b2, 0x08);
      000D49 30 97 03         [24] 3536 	jnb	_P1_7,00110$
      000D4C 43 07 08         [24] 3537 	orl	ar7,#0x08
      000D4F                       3538 00110$:
      000D4F 00               [12] 3539 	nop	
      000D50 00               [12] 3540 	nop	
      000D51 00               [12] 3541 	nop	
      000D52 00               [12] 3542 	nop	
      000D53 00               [12] 3543 	nop	
      000D54 00               [12] 3544 	nop	
      000D55 00               [12] 3545 	nop	
      000D56 00               [12] 3546 	nop	
      000D57 00               [12] 3547 	nop	
      000D58 00               [12] 3548 	nop	
      000D59 00               [12] 3549 	nop	
      000D5A 00               [12] 3550 	nop	
      000D5B 00               [12] 3551 	nop	
      000D5C 00               [12] 3552 	nop	
      000D5D 00               [12] 3553 	nop	
      000D5E 00               [12] 3554 	nop	
      000D5F 00               [12] 3555 	nop	
      000D60 00               [12] 3556 	nop	
      000D61 00               [12] 3557 	nop	
      000D62 00               [12] 3558 	nop	
      000D63 00               [12] 3559 	nop	
      000D64 00               [12] 3560 	nop	
      000D65 00               [12] 3561 	nop	
      000D66 00               [12] 3562 	nop	
      000D67 00               [12] 3563 	nop	
      000D68 00               [12] 3564 	nop	
      000D69 00               [12] 3565 	nop	
      000D6A 00               [12] 3566 	nop	
      000D6B 00               [12] 3567 	nop	
      000D6C 00               [12] 3568 	nop	
      000D6D 00               [12] 3569 	nop	
      000D6E 00               [12] 3570 	nop	
      000D6F 00               [12] 3571 	nop	
      000D70 00               [12] 3572 	nop	
      000D71 00               [12] 3573 	nop	
      000D72 00               [12] 3574 	nop	
      000D73 00               [12] 3575 	nop	
      000D74 00               [12] 3576 	nop	
      000D75 00               [12] 3577 	nop	
      000D76 00               [12] 3578 	nop	
      000D77 00               [12] 3579 	nop	
      000D78 00               [12] 3580 	nop	
      000D79 00               [12] 3581 	nop	
      000D7A 00               [12] 3582 	nop	
      000D7B 00               [12] 3583 	nop	
      000D7C 00               [12] 3584 	nop	
      000D7D 00               [12] 3585 	nop	
      000D7E 00               [12] 3586 	nop	
                                   3587 ;	../dshot.c:157: SAMPLE_BIT(b2, 0x04);
      000D7F 30 97 03         [24] 3588 	jnb	_P1_7,00112$
      000D82 43 07 04         [24] 3589 	orl	ar7,#0x04
      000D85                       3590 00112$:
      000D85 00               [12] 3591 	nop	
      000D86 00               [12] 3592 	nop	
      000D87 00               [12] 3593 	nop	
      000D88 00               [12] 3594 	nop	
      000D89 00               [12] 3595 	nop	
      000D8A 00               [12] 3596 	nop	
      000D8B 00               [12] 3597 	nop	
      000D8C 00               [12] 3598 	nop	
      000D8D 00               [12] 3599 	nop	
      000D8E 00               [12] 3600 	nop	
      000D8F 00               [12] 3601 	nop	
      000D90 00               [12] 3602 	nop	
      000D91 00               [12] 3603 	nop	
      000D92 00               [12] 3604 	nop	
      000D93 00               [12] 3605 	nop	
      000D94 00               [12] 3606 	nop	
      000D95 00               [12] 3607 	nop	
      000D96 00               [12] 3608 	nop	
      000D97 00               [12] 3609 	nop	
      000D98 00               [12] 3610 	nop	
      000D99 00               [12] 3611 	nop	
      000D9A 00               [12] 3612 	nop	
      000D9B 00               [12] 3613 	nop	
      000D9C 00               [12] 3614 	nop	
      000D9D 00               [12] 3615 	nop	
      000D9E 00               [12] 3616 	nop	
      000D9F 00               [12] 3617 	nop	
      000DA0 00               [12] 3618 	nop	
      000DA1 00               [12] 3619 	nop	
      000DA2 00               [12] 3620 	nop	
      000DA3 00               [12] 3621 	nop	
      000DA4 00               [12] 3622 	nop	
      000DA5 00               [12] 3623 	nop	
      000DA6 00               [12] 3624 	nop	
      000DA7 00               [12] 3625 	nop	
      000DA8 00               [12] 3626 	nop	
      000DA9 00               [12] 3627 	nop	
      000DAA 00               [12] 3628 	nop	
      000DAB 00               [12] 3629 	nop	
      000DAC 00               [12] 3630 	nop	
      000DAD 00               [12] 3631 	nop	
      000DAE 00               [12] 3632 	nop	
      000DAF 00               [12] 3633 	nop	
      000DB0 00               [12] 3634 	nop	
      000DB1 00               [12] 3635 	nop	
      000DB2 00               [12] 3636 	nop	
      000DB3 00               [12] 3637 	nop	
      000DB4 00               [12] 3638 	nop	
                                   3639 ;	../dshot.c:158: SAMPLE_BIT(b2, 0x02);
      000DB5 30 97 03         [24] 3640 	jnb	_P1_7,00114$
      000DB8 43 07 02         [24] 3641 	orl	ar7,#0x02
      000DBB                       3642 00114$:
      000DBB 00               [12] 3643 	nop	
      000DBC 00               [12] 3644 	nop	
      000DBD 00               [12] 3645 	nop	
      000DBE 00               [12] 3646 	nop	
      000DBF 00               [12] 3647 	nop	
      000DC0 00               [12] 3648 	nop	
      000DC1 00               [12] 3649 	nop	
      000DC2 00               [12] 3650 	nop	
      000DC3 00               [12] 3651 	nop	
      000DC4 00               [12] 3652 	nop	
      000DC5 00               [12] 3653 	nop	
      000DC6 00               [12] 3654 	nop	
      000DC7 00               [12] 3655 	nop	
      000DC8 00               [12] 3656 	nop	
      000DC9 00               [12] 3657 	nop	
      000DCA 00               [12] 3658 	nop	
      000DCB 00               [12] 3659 	nop	
      000DCC 00               [12] 3660 	nop	
      000DCD 00               [12] 3661 	nop	
      000DCE 00               [12] 3662 	nop	
      000DCF 00               [12] 3663 	nop	
      000DD0 00               [12] 3664 	nop	
      000DD1 00               [12] 3665 	nop	
      000DD2 00               [12] 3666 	nop	
      000DD3 00               [12] 3667 	nop	
      000DD4 00               [12] 3668 	nop	
      000DD5 00               [12] 3669 	nop	
      000DD6 00               [12] 3670 	nop	
      000DD7 00               [12] 3671 	nop	
      000DD8 00               [12] 3672 	nop	
      000DD9 00               [12] 3673 	nop	
      000DDA 00               [12] 3674 	nop	
      000DDB 00               [12] 3675 	nop	
      000DDC 00               [12] 3676 	nop	
      000DDD 00               [12] 3677 	nop	
      000DDE 00               [12] 3678 	nop	
      000DDF 00               [12] 3679 	nop	
      000DE0 00               [12] 3680 	nop	
      000DE1 00               [12] 3681 	nop	
      000DE2 00               [12] 3682 	nop	
      000DE3 00               [12] 3683 	nop	
      000DE4 00               [12] 3684 	nop	
      000DE5 00               [12] 3685 	nop	
      000DE6 00               [12] 3686 	nop	
      000DE7 00               [12] 3687 	nop	
      000DE8 00               [12] 3688 	nop	
      000DE9 00               [12] 3689 	nop	
      000DEA 00               [12] 3690 	nop	
                                   3691 ;	../dshot.c:159: SAMPLE_BIT(b2, 0x01);
      000DEB 30 97 03         [24] 3692 	jnb	_P1_7,00116$
      000DEE 43 07 01         [24] 3693 	orl	ar7,#0x01
      000DF1                       3694 00116$:
      000DF1 00               [12] 3695 	nop	
      000DF2 00               [12] 3696 	nop	
      000DF3 00               [12] 3697 	nop	
      000DF4 00               [12] 3698 	nop	
      000DF5 00               [12] 3699 	nop	
      000DF6 00               [12] 3700 	nop	
      000DF7 00               [12] 3701 	nop	
      000DF8 00               [12] 3702 	nop	
      000DF9 00               [12] 3703 	nop	
      000DFA 00               [12] 3704 	nop	
      000DFB 00               [12] 3705 	nop	
      000DFC 00               [12] 3706 	nop	
      000DFD 00               [12] 3707 	nop	
      000DFE 00               [12] 3708 	nop	
      000DFF 00               [12] 3709 	nop	
      000E00 00               [12] 3710 	nop	
      000E01 00               [12] 3711 	nop	
      000E02 00               [12] 3712 	nop	
      000E03 00               [12] 3713 	nop	
      000E04 00               [12] 3714 	nop	
      000E05 00               [12] 3715 	nop	
      000E06 00               [12] 3716 	nop	
      000E07 00               [12] 3717 	nop	
      000E08 00               [12] 3718 	nop	
      000E09 00               [12] 3719 	nop	
      000E0A 00               [12] 3720 	nop	
      000E0B 00               [12] 3721 	nop	
      000E0C 00               [12] 3722 	nop	
      000E0D 00               [12] 3723 	nop	
      000E0E 00               [12] 3724 	nop	
      000E0F 00               [12] 3725 	nop	
      000E10 00               [12] 3726 	nop	
      000E11 00               [12] 3727 	nop	
      000E12 00               [12] 3728 	nop	
      000E13 00               [12] 3729 	nop	
      000E14 00               [12] 3730 	nop	
      000E15 00               [12] 3731 	nop	
      000E16 00               [12] 3732 	nop	
      000E17 00               [12] 3733 	nop	
      000E18 00               [12] 3734 	nop	
      000E19 00               [12] 3735 	nop	
      000E1A 00               [12] 3736 	nop	
      000E1B 00               [12] 3737 	nop	
      000E1C 00               [12] 3738 	nop	
      000E1D 00               [12] 3739 	nop	
      000E1E 00               [12] 3740 	nop	
      000E1F 00               [12] 3741 	nop	
      000E20 00               [12] 3742 	nop	
                                   3743 ;	../dshot.c:162: SAMPLE_BIT(b1, 0x80);
      000E21 30 97 02         [24] 3744 	jnb	_P1_7,00118$
      000E24 7E 80            [12] 3745 	mov	r6,#0x80
      000E26                       3746 00118$:
      000E26 00               [12] 3747 	nop	
      000E27 00               [12] 3748 	nop	
      000E28 00               [12] 3749 	nop	
      000E29 00               [12] 3750 	nop	
      000E2A 00               [12] 3751 	nop	
      000E2B 00               [12] 3752 	nop	
      000E2C 00               [12] 3753 	nop	
      000E2D 00               [12] 3754 	nop	
      000E2E 00               [12] 3755 	nop	
      000E2F 00               [12] 3756 	nop	
      000E30 00               [12] 3757 	nop	
      000E31 00               [12] 3758 	nop	
      000E32 00               [12] 3759 	nop	
      000E33 00               [12] 3760 	nop	
      000E34 00               [12] 3761 	nop	
      000E35 00               [12] 3762 	nop	
      000E36 00               [12] 3763 	nop	
      000E37 00               [12] 3764 	nop	
      000E38 00               [12] 3765 	nop	
      000E39 00               [12] 3766 	nop	
      000E3A 00               [12] 3767 	nop	
      000E3B 00               [12] 3768 	nop	
      000E3C 00               [12] 3769 	nop	
      000E3D 00               [12] 3770 	nop	
      000E3E 00               [12] 3771 	nop	
      000E3F 00               [12] 3772 	nop	
      000E40 00               [12] 3773 	nop	
      000E41 00               [12] 3774 	nop	
      000E42 00               [12] 3775 	nop	
      000E43 00               [12] 3776 	nop	
      000E44 00               [12] 3777 	nop	
      000E45 00               [12] 3778 	nop	
      000E46 00               [12] 3779 	nop	
      000E47 00               [12] 3780 	nop	
      000E48 00               [12] 3781 	nop	
      000E49 00               [12] 3782 	nop	
      000E4A 00               [12] 3783 	nop	
      000E4B 00               [12] 3784 	nop	
      000E4C 00               [12] 3785 	nop	
      000E4D 00               [12] 3786 	nop	
      000E4E 00               [12] 3787 	nop	
      000E4F 00               [12] 3788 	nop	
      000E50 00               [12] 3789 	nop	
      000E51 00               [12] 3790 	nop	
      000E52 00               [12] 3791 	nop	
      000E53 00               [12] 3792 	nop	
      000E54 00               [12] 3793 	nop	
      000E55 00               [12] 3794 	nop	
                                   3795 ;	../dshot.c:163: SAMPLE_BIT(b1, 0x40);
      000E56 30 97 03         [24] 3796 	jnb	_P1_7,00120$
      000E59 43 06 40         [24] 3797 	orl	ar6,#0x40
      000E5C                       3798 00120$:
      000E5C 00               [12] 3799 	nop	
      000E5D 00               [12] 3800 	nop	
      000E5E 00               [12] 3801 	nop	
      000E5F 00               [12] 3802 	nop	
      000E60 00               [12] 3803 	nop	
      000E61 00               [12] 3804 	nop	
      000E62 00               [12] 3805 	nop	
      000E63 00               [12] 3806 	nop	
      000E64 00               [12] 3807 	nop	
      000E65 00               [12] 3808 	nop	
      000E66 00               [12] 3809 	nop	
      000E67 00               [12] 3810 	nop	
      000E68 00               [12] 3811 	nop	
      000E69 00               [12] 3812 	nop	
      000E6A 00               [12] 3813 	nop	
      000E6B 00               [12] 3814 	nop	
      000E6C 00               [12] 3815 	nop	
      000E6D 00               [12] 3816 	nop	
      000E6E 00               [12] 3817 	nop	
      000E6F 00               [12] 3818 	nop	
      000E70 00               [12] 3819 	nop	
      000E71 00               [12] 3820 	nop	
      000E72 00               [12] 3821 	nop	
      000E73 00               [12] 3822 	nop	
      000E74 00               [12] 3823 	nop	
      000E75 00               [12] 3824 	nop	
      000E76 00               [12] 3825 	nop	
      000E77 00               [12] 3826 	nop	
      000E78 00               [12] 3827 	nop	
      000E79 00               [12] 3828 	nop	
      000E7A 00               [12] 3829 	nop	
      000E7B 00               [12] 3830 	nop	
      000E7C 00               [12] 3831 	nop	
      000E7D 00               [12] 3832 	nop	
      000E7E 00               [12] 3833 	nop	
      000E7F 00               [12] 3834 	nop	
      000E80 00               [12] 3835 	nop	
      000E81 00               [12] 3836 	nop	
      000E82 00               [12] 3837 	nop	
      000E83 00               [12] 3838 	nop	
      000E84 00               [12] 3839 	nop	
      000E85 00               [12] 3840 	nop	
      000E86 00               [12] 3841 	nop	
      000E87 00               [12] 3842 	nop	
      000E88 00               [12] 3843 	nop	
      000E89 00               [12] 3844 	nop	
      000E8A 00               [12] 3845 	nop	
      000E8B 00               [12] 3846 	nop	
                                   3847 ;	../dshot.c:164: SAMPLE_BIT(b1, 0x20);
      000E8C 30 97 03         [24] 3848 	jnb	_P1_7,00122$
      000E8F 43 06 20         [24] 3849 	orl	ar6,#0x20
      000E92                       3850 00122$:
      000E92 00               [12] 3851 	nop	
      000E93 00               [12] 3852 	nop	
      000E94 00               [12] 3853 	nop	
      000E95 00               [12] 3854 	nop	
      000E96 00               [12] 3855 	nop	
      000E97 00               [12] 3856 	nop	
      000E98 00               [12] 3857 	nop	
      000E99 00               [12] 3858 	nop	
      000E9A 00               [12] 3859 	nop	
      000E9B 00               [12] 3860 	nop	
      000E9C 00               [12] 3861 	nop	
      000E9D 00               [12] 3862 	nop	
      000E9E 00               [12] 3863 	nop	
      000E9F 00               [12] 3864 	nop	
      000EA0 00               [12] 3865 	nop	
      000EA1 00               [12] 3866 	nop	
      000EA2 00               [12] 3867 	nop	
      000EA3 00               [12] 3868 	nop	
      000EA4 00               [12] 3869 	nop	
      000EA5 00               [12] 3870 	nop	
      000EA6 00               [12] 3871 	nop	
      000EA7 00               [12] 3872 	nop	
      000EA8 00               [12] 3873 	nop	
      000EA9 00               [12] 3874 	nop	
      000EAA 00               [12] 3875 	nop	
      000EAB 00               [12] 3876 	nop	
      000EAC 00               [12] 3877 	nop	
      000EAD 00               [12] 3878 	nop	
      000EAE 00               [12] 3879 	nop	
      000EAF 00               [12] 3880 	nop	
      000EB0 00               [12] 3881 	nop	
      000EB1 00               [12] 3882 	nop	
      000EB2 00               [12] 3883 	nop	
      000EB3 00               [12] 3884 	nop	
      000EB4 00               [12] 3885 	nop	
      000EB5 00               [12] 3886 	nop	
      000EB6 00               [12] 3887 	nop	
      000EB7 00               [12] 3888 	nop	
      000EB8 00               [12] 3889 	nop	
      000EB9 00               [12] 3890 	nop	
      000EBA 00               [12] 3891 	nop	
      000EBB 00               [12] 3892 	nop	
      000EBC 00               [12] 3893 	nop	
      000EBD 00               [12] 3894 	nop	
      000EBE 00               [12] 3895 	nop	
      000EBF 00               [12] 3896 	nop	
      000EC0 00               [12] 3897 	nop	
      000EC1 00               [12] 3898 	nop	
                                   3899 ;	../dshot.c:165: SAMPLE_BIT(b1, 0x10);
      000EC2 30 97 03         [24] 3900 	jnb	_P1_7,00124$
      000EC5 43 06 10         [24] 3901 	orl	ar6,#0x10
      000EC8                       3902 00124$:
      000EC8 00               [12] 3903 	nop	
      000EC9 00               [12] 3904 	nop	
      000ECA 00               [12] 3905 	nop	
      000ECB 00               [12] 3906 	nop	
      000ECC 00               [12] 3907 	nop	
      000ECD 00               [12] 3908 	nop	
      000ECE 00               [12] 3909 	nop	
      000ECF 00               [12] 3910 	nop	
      000ED0 00               [12] 3911 	nop	
      000ED1 00               [12] 3912 	nop	
      000ED2 00               [12] 3913 	nop	
      000ED3 00               [12] 3914 	nop	
      000ED4 00               [12] 3915 	nop	
      000ED5 00               [12] 3916 	nop	
      000ED6 00               [12] 3917 	nop	
      000ED7 00               [12] 3918 	nop	
      000ED8 00               [12] 3919 	nop	
      000ED9 00               [12] 3920 	nop	
      000EDA 00               [12] 3921 	nop	
      000EDB 00               [12] 3922 	nop	
      000EDC 00               [12] 3923 	nop	
      000EDD 00               [12] 3924 	nop	
      000EDE 00               [12] 3925 	nop	
      000EDF 00               [12] 3926 	nop	
      000EE0 00               [12] 3927 	nop	
      000EE1 00               [12] 3928 	nop	
      000EE2 00               [12] 3929 	nop	
      000EE3 00               [12] 3930 	nop	
      000EE4 00               [12] 3931 	nop	
      000EE5 00               [12] 3932 	nop	
      000EE6 00               [12] 3933 	nop	
      000EE7 00               [12] 3934 	nop	
      000EE8 00               [12] 3935 	nop	
      000EE9 00               [12] 3936 	nop	
      000EEA 00               [12] 3937 	nop	
      000EEB 00               [12] 3938 	nop	
      000EEC 00               [12] 3939 	nop	
      000EED 00               [12] 3940 	nop	
      000EEE 00               [12] 3941 	nop	
      000EEF 00               [12] 3942 	nop	
      000EF0 00               [12] 3943 	nop	
      000EF1 00               [12] 3944 	nop	
      000EF2 00               [12] 3945 	nop	
      000EF3 00               [12] 3946 	nop	
      000EF4 00               [12] 3947 	nop	
      000EF5 00               [12] 3948 	nop	
      000EF6 00               [12] 3949 	nop	
      000EF7 00               [12] 3950 	nop	
                                   3951 ;	../dshot.c:166: SAMPLE_BIT(b1, 0x08);
      000EF8 30 97 03         [24] 3952 	jnb	_P1_7,00126$
      000EFB 43 06 08         [24] 3953 	orl	ar6,#0x08
      000EFE                       3954 00126$:
      000EFE 00               [12] 3955 	nop	
      000EFF 00               [12] 3956 	nop	
      000F00 00               [12] 3957 	nop	
      000F01 00               [12] 3958 	nop	
      000F02 00               [12] 3959 	nop	
      000F03 00               [12] 3960 	nop	
      000F04 00               [12] 3961 	nop	
      000F05 00               [12] 3962 	nop	
      000F06 00               [12] 3963 	nop	
      000F07 00               [12] 3964 	nop	
      000F08 00               [12] 3965 	nop	
      000F09 00               [12] 3966 	nop	
      000F0A 00               [12] 3967 	nop	
      000F0B 00               [12] 3968 	nop	
      000F0C 00               [12] 3969 	nop	
      000F0D 00               [12] 3970 	nop	
      000F0E 00               [12] 3971 	nop	
      000F0F 00               [12] 3972 	nop	
      000F10 00               [12] 3973 	nop	
      000F11 00               [12] 3974 	nop	
      000F12 00               [12] 3975 	nop	
      000F13 00               [12] 3976 	nop	
      000F14 00               [12] 3977 	nop	
      000F15 00               [12] 3978 	nop	
      000F16 00               [12] 3979 	nop	
      000F17 00               [12] 3980 	nop	
      000F18 00               [12] 3981 	nop	
      000F19 00               [12] 3982 	nop	
      000F1A 00               [12] 3983 	nop	
      000F1B 00               [12] 3984 	nop	
      000F1C 00               [12] 3985 	nop	
      000F1D 00               [12] 3986 	nop	
      000F1E 00               [12] 3987 	nop	
      000F1F 00               [12] 3988 	nop	
      000F20 00               [12] 3989 	nop	
      000F21 00               [12] 3990 	nop	
      000F22 00               [12] 3991 	nop	
      000F23 00               [12] 3992 	nop	
      000F24 00               [12] 3993 	nop	
      000F25 00               [12] 3994 	nop	
      000F26 00               [12] 3995 	nop	
      000F27 00               [12] 3996 	nop	
      000F28 00               [12] 3997 	nop	
      000F29 00               [12] 3998 	nop	
      000F2A 00               [12] 3999 	nop	
      000F2B 00               [12] 4000 	nop	
      000F2C 00               [12] 4001 	nop	
      000F2D 00               [12] 4002 	nop	
                                   4003 ;	../dshot.c:167: SAMPLE_BIT(b1, 0x04);
      000F2E 30 97 03         [24] 4004 	jnb	_P1_7,00128$
      000F31 43 06 04         [24] 4005 	orl	ar6,#0x04
      000F34                       4006 00128$:
      000F34 00               [12] 4007 	nop	
      000F35 00               [12] 4008 	nop	
      000F36 00               [12] 4009 	nop	
      000F37 00               [12] 4010 	nop	
      000F38 00               [12] 4011 	nop	
      000F39 00               [12] 4012 	nop	
      000F3A 00               [12] 4013 	nop	
      000F3B 00               [12] 4014 	nop	
      000F3C 00               [12] 4015 	nop	
      000F3D 00               [12] 4016 	nop	
      000F3E 00               [12] 4017 	nop	
      000F3F 00               [12] 4018 	nop	
      000F40 00               [12] 4019 	nop	
      000F41 00               [12] 4020 	nop	
      000F42 00               [12] 4021 	nop	
      000F43 00               [12] 4022 	nop	
      000F44 00               [12] 4023 	nop	
      000F45 00               [12] 4024 	nop	
      000F46 00               [12] 4025 	nop	
      000F47 00               [12] 4026 	nop	
      000F48 00               [12] 4027 	nop	
      000F49 00               [12] 4028 	nop	
      000F4A 00               [12] 4029 	nop	
      000F4B 00               [12] 4030 	nop	
      000F4C 00               [12] 4031 	nop	
      000F4D 00               [12] 4032 	nop	
      000F4E 00               [12] 4033 	nop	
      000F4F 00               [12] 4034 	nop	
      000F50 00               [12] 4035 	nop	
      000F51 00               [12] 4036 	nop	
      000F52 00               [12] 4037 	nop	
      000F53 00               [12] 4038 	nop	
      000F54 00               [12] 4039 	nop	
      000F55 00               [12] 4040 	nop	
      000F56 00               [12] 4041 	nop	
      000F57 00               [12] 4042 	nop	
      000F58 00               [12] 4043 	nop	
      000F59 00               [12] 4044 	nop	
      000F5A 00               [12] 4045 	nop	
      000F5B 00               [12] 4046 	nop	
      000F5C 00               [12] 4047 	nop	
      000F5D 00               [12] 4048 	nop	
      000F5E 00               [12] 4049 	nop	
      000F5F 00               [12] 4050 	nop	
      000F60 00               [12] 4051 	nop	
      000F61 00               [12] 4052 	nop	
      000F62 00               [12] 4053 	nop	
      000F63 00               [12] 4054 	nop	
                                   4055 ;	../dshot.c:168: SAMPLE_BIT(b1, 0x02);
      000F64 30 97 03         [24] 4056 	jnb	_P1_7,00130$
      000F67 43 06 02         [24] 4057 	orl	ar6,#0x02
      000F6A                       4058 00130$:
      000F6A 00               [12] 4059 	nop	
      000F6B 00               [12] 4060 	nop	
      000F6C 00               [12] 4061 	nop	
      000F6D 00               [12] 4062 	nop	
      000F6E 00               [12] 4063 	nop	
      000F6F 00               [12] 4064 	nop	
      000F70 00               [12] 4065 	nop	
      000F71 00               [12] 4066 	nop	
      000F72 00               [12] 4067 	nop	
      000F73 00               [12] 4068 	nop	
      000F74 00               [12] 4069 	nop	
      000F75 00               [12] 4070 	nop	
      000F76 00               [12] 4071 	nop	
      000F77 00               [12] 4072 	nop	
      000F78 00               [12] 4073 	nop	
      000F79 00               [12] 4074 	nop	
      000F7A 00               [12] 4075 	nop	
      000F7B 00               [12] 4076 	nop	
      000F7C 00               [12] 4077 	nop	
      000F7D 00               [12] 4078 	nop	
      000F7E 00               [12] 4079 	nop	
      000F7F 00               [12] 4080 	nop	
      000F80 00               [12] 4081 	nop	
      000F81 00               [12] 4082 	nop	
      000F82 00               [12] 4083 	nop	
      000F83 00               [12] 4084 	nop	
      000F84 00               [12] 4085 	nop	
      000F85 00               [12] 4086 	nop	
      000F86 00               [12] 4087 	nop	
      000F87 00               [12] 4088 	nop	
      000F88 00               [12] 4089 	nop	
      000F89 00               [12] 4090 	nop	
      000F8A 00               [12] 4091 	nop	
      000F8B 00               [12] 4092 	nop	
      000F8C 00               [12] 4093 	nop	
      000F8D 00               [12] 4094 	nop	
      000F8E 00               [12] 4095 	nop	
      000F8F 00               [12] 4096 	nop	
      000F90 00               [12] 4097 	nop	
      000F91 00               [12] 4098 	nop	
      000F92 00               [12] 4099 	nop	
      000F93 00               [12] 4100 	nop	
      000F94 00               [12] 4101 	nop	
      000F95 00               [12] 4102 	nop	
      000F96 00               [12] 4103 	nop	
      000F97 00               [12] 4104 	nop	
      000F98 00               [12] 4105 	nop	
      000F99 00               [12] 4106 	nop	
                                   4107 ;	../dshot.c:169: SAMPLE_BIT(b1, 0x01);
      000F9A 30 97 03         [24] 4108 	jnb	_P1_7,00132$
      000F9D 43 06 01         [24] 4109 	orl	ar6,#0x01
      000FA0                       4110 00132$:
      000FA0 00               [12] 4111 	nop	
      000FA1 00               [12] 4112 	nop	
      000FA2 00               [12] 4113 	nop	
      000FA3 00               [12] 4114 	nop	
      000FA4 00               [12] 4115 	nop	
      000FA5 00               [12] 4116 	nop	
      000FA6 00               [12] 4117 	nop	
      000FA7 00               [12] 4118 	nop	
      000FA8 00               [12] 4119 	nop	
      000FA9 00               [12] 4120 	nop	
      000FAA 00               [12] 4121 	nop	
      000FAB 00               [12] 4122 	nop	
      000FAC 00               [12] 4123 	nop	
      000FAD 00               [12] 4124 	nop	
      000FAE 00               [12] 4125 	nop	
      000FAF 00               [12] 4126 	nop	
      000FB0 00               [12] 4127 	nop	
      000FB1 00               [12] 4128 	nop	
      000FB2 00               [12] 4129 	nop	
      000FB3 00               [12] 4130 	nop	
      000FB4 00               [12] 4131 	nop	
      000FB5 00               [12] 4132 	nop	
      000FB6 00               [12] 4133 	nop	
      000FB7 00               [12] 4134 	nop	
      000FB8 00               [12] 4135 	nop	
      000FB9 00               [12] 4136 	nop	
      000FBA 00               [12] 4137 	nop	
      000FBB 00               [12] 4138 	nop	
      000FBC 00               [12] 4139 	nop	
      000FBD 00               [12] 4140 	nop	
      000FBE 00               [12] 4141 	nop	
      000FBF 00               [12] 4142 	nop	
      000FC0 00               [12] 4143 	nop	
      000FC1 00               [12] 4144 	nop	
      000FC2 00               [12] 4145 	nop	
      000FC3 00               [12] 4146 	nop	
      000FC4 00               [12] 4147 	nop	
      000FC5 00               [12] 4148 	nop	
      000FC6 00               [12] 4149 	nop	
      000FC7 00               [12] 4150 	nop	
      000FC8 00               [12] 4151 	nop	
      000FC9 00               [12] 4152 	nop	
      000FCA 00               [12] 4153 	nop	
      000FCB 00               [12] 4154 	nop	
      000FCC 00               [12] 4155 	nop	
      000FCD 00               [12] 4156 	nop	
      000FCE 00               [12] 4157 	nop	
      000FCF 00               [12] 4158 	nop	
                                   4159 ;	../dshot.c:172: SAMPLE_BIT(b0, 0x80);
      000FD0 30 97 03         [24] 4160 	jnb	_P1_7,00134$
      000FD3 75 10 80         [24] 4161 	mov	_dshot_tel_read_raw21_b0_10000_130,#0x80
      000FD6                       4162 00134$:
      000FD6 00               [12] 4163 	nop	
      000FD7 00               [12] 4164 	nop	
      000FD8 00               [12] 4165 	nop	
      000FD9 00               [12] 4166 	nop	
      000FDA 00               [12] 4167 	nop	
      000FDB 00               [12] 4168 	nop	
      000FDC 00               [12] 4169 	nop	
      000FDD 00               [12] 4170 	nop	
      000FDE 00               [12] 4171 	nop	
      000FDF 00               [12] 4172 	nop	
      000FE0 00               [12] 4173 	nop	
      000FE1 00               [12] 4174 	nop	
      000FE2 00               [12] 4175 	nop	
      000FE3 00               [12] 4176 	nop	
      000FE4 00               [12] 4177 	nop	
      000FE5 00               [12] 4178 	nop	
      000FE6 00               [12] 4179 	nop	
      000FE7 00               [12] 4180 	nop	
      000FE8 00               [12] 4181 	nop	
      000FE9 00               [12] 4182 	nop	
      000FEA 00               [12] 4183 	nop	
      000FEB 00               [12] 4184 	nop	
      000FEC 00               [12] 4185 	nop	
      000FED 00               [12] 4186 	nop	
      000FEE 00               [12] 4187 	nop	
      000FEF 00               [12] 4188 	nop	
      000FF0 00               [12] 4189 	nop	
      000FF1 00               [12] 4190 	nop	
      000FF2 00               [12] 4191 	nop	
      000FF3 00               [12] 4192 	nop	
      000FF4 00               [12] 4193 	nop	
      000FF5 00               [12] 4194 	nop	
      000FF6 00               [12] 4195 	nop	
      000FF7 00               [12] 4196 	nop	
      000FF8 00               [12] 4197 	nop	
      000FF9 00               [12] 4198 	nop	
      000FFA 00               [12] 4199 	nop	
      000FFB 00               [12] 4200 	nop	
      000FFC 00               [12] 4201 	nop	
      000FFD 00               [12] 4202 	nop	
      000FFE 00               [12] 4203 	nop	
      000FFF 00               [12] 4204 	nop	
      001000 00               [12] 4205 	nop	
      001001 00               [12] 4206 	nop	
      001002 00               [12] 4207 	nop	
      001003 00               [12] 4208 	nop	
      001004 00               [12] 4209 	nop	
      001005 00               [12] 4210 	nop	
                                   4211 ;	../dshot.c:173: SAMPLE_BIT(b0, 0x40);
      001006 30 97 03         [24] 4212 	jnb	_P1_7,00136$
      001009 43 10 40         [24] 4213 	orl	_dshot_tel_read_raw21_b0_10000_130,#0x40
      00100C                       4214 00136$:
      00100C 00               [12] 4215 	nop	
      00100D 00               [12] 4216 	nop	
      00100E 00               [12] 4217 	nop	
      00100F 00               [12] 4218 	nop	
      001010 00               [12] 4219 	nop	
      001011 00               [12] 4220 	nop	
      001012 00               [12] 4221 	nop	
      001013 00               [12] 4222 	nop	
      001014 00               [12] 4223 	nop	
      001015 00               [12] 4224 	nop	
      001016 00               [12] 4225 	nop	
      001017 00               [12] 4226 	nop	
      001018 00               [12] 4227 	nop	
      001019 00               [12] 4228 	nop	
      00101A 00               [12] 4229 	nop	
      00101B 00               [12] 4230 	nop	
      00101C 00               [12] 4231 	nop	
      00101D 00               [12] 4232 	nop	
      00101E 00               [12] 4233 	nop	
      00101F 00               [12] 4234 	nop	
      001020 00               [12] 4235 	nop	
      001021 00               [12] 4236 	nop	
      001022 00               [12] 4237 	nop	
      001023 00               [12] 4238 	nop	
      001024 00               [12] 4239 	nop	
      001025 00               [12] 4240 	nop	
      001026 00               [12] 4241 	nop	
      001027 00               [12] 4242 	nop	
      001028 00               [12] 4243 	nop	
      001029 00               [12] 4244 	nop	
      00102A 00               [12] 4245 	nop	
      00102B 00               [12] 4246 	nop	
      00102C 00               [12] 4247 	nop	
      00102D 00               [12] 4248 	nop	
      00102E 00               [12] 4249 	nop	
      00102F 00               [12] 4250 	nop	
      001030 00               [12] 4251 	nop	
      001031 00               [12] 4252 	nop	
      001032 00               [12] 4253 	nop	
      001033 00               [12] 4254 	nop	
      001034 00               [12] 4255 	nop	
      001035 00               [12] 4256 	nop	
      001036 00               [12] 4257 	nop	
      001037 00               [12] 4258 	nop	
      001038 00               [12] 4259 	nop	
      001039 00               [12] 4260 	nop	
      00103A 00               [12] 4261 	nop	
      00103B 00               [12] 4262 	nop	
                                   4263 ;	../dshot.c:174: SAMPLE_BIT(b0, 0x20);
      00103C 30 97 03         [24] 4264 	jnb	_P1_7,00138$
      00103F 43 10 20         [24] 4265 	orl	_dshot_tel_read_raw21_b0_10000_130,#0x20
      001042                       4266 00138$:
      001042 00               [12] 4267 	nop	
      001043 00               [12] 4268 	nop	
      001044 00               [12] 4269 	nop	
      001045 00               [12] 4270 	nop	
      001046 00               [12] 4271 	nop	
      001047 00               [12] 4272 	nop	
      001048 00               [12] 4273 	nop	
      001049 00               [12] 4274 	nop	
      00104A 00               [12] 4275 	nop	
      00104B 00               [12] 4276 	nop	
      00104C 00               [12] 4277 	nop	
      00104D 00               [12] 4278 	nop	
      00104E 00               [12] 4279 	nop	
      00104F 00               [12] 4280 	nop	
      001050 00               [12] 4281 	nop	
      001051 00               [12] 4282 	nop	
      001052 00               [12] 4283 	nop	
      001053 00               [12] 4284 	nop	
      001054 00               [12] 4285 	nop	
      001055 00               [12] 4286 	nop	
      001056 00               [12] 4287 	nop	
      001057 00               [12] 4288 	nop	
      001058 00               [12] 4289 	nop	
      001059 00               [12] 4290 	nop	
      00105A 00               [12] 4291 	nop	
      00105B 00               [12] 4292 	nop	
      00105C 00               [12] 4293 	nop	
      00105D 00               [12] 4294 	nop	
      00105E 00               [12] 4295 	nop	
      00105F 00               [12] 4296 	nop	
      001060 00               [12] 4297 	nop	
      001061 00               [12] 4298 	nop	
      001062 00               [12] 4299 	nop	
      001063 00               [12] 4300 	nop	
      001064 00               [12] 4301 	nop	
      001065 00               [12] 4302 	nop	
      001066 00               [12] 4303 	nop	
      001067 00               [12] 4304 	nop	
      001068 00               [12] 4305 	nop	
      001069 00               [12] 4306 	nop	
      00106A 00               [12] 4307 	nop	
      00106B 00               [12] 4308 	nop	
      00106C 00               [12] 4309 	nop	
      00106D 00               [12] 4310 	nop	
      00106E 00               [12] 4311 	nop	
      00106F 00               [12] 4312 	nop	
      001070 00               [12] 4313 	nop	
      001071 00               [12] 4314 	nop	
                                   4315 ;	../dshot.c:175: SAMPLE_BIT(b0, 0x10);
      001072 30 97 03         [24] 4316 	jnb	_P1_7,00140$
      001075 43 10 10         [24] 4317 	orl	_dshot_tel_read_raw21_b0_10000_130,#0x10
      001078                       4318 00140$:
      001078 00               [12] 4319 	nop	
      001079 00               [12] 4320 	nop	
      00107A 00               [12] 4321 	nop	
      00107B 00               [12] 4322 	nop	
      00107C 00               [12] 4323 	nop	
      00107D 00               [12] 4324 	nop	
      00107E 00               [12] 4325 	nop	
      00107F 00               [12] 4326 	nop	
      001080 00               [12] 4327 	nop	
      001081 00               [12] 4328 	nop	
      001082 00               [12] 4329 	nop	
      001083 00               [12] 4330 	nop	
      001084 00               [12] 4331 	nop	
      001085 00               [12] 4332 	nop	
      001086 00               [12] 4333 	nop	
      001087 00               [12] 4334 	nop	
      001088 00               [12] 4335 	nop	
      001089 00               [12] 4336 	nop	
      00108A 00               [12] 4337 	nop	
      00108B 00               [12] 4338 	nop	
      00108C 00               [12] 4339 	nop	
      00108D 00               [12] 4340 	nop	
      00108E 00               [12] 4341 	nop	
      00108F 00               [12] 4342 	nop	
      001090 00               [12] 4343 	nop	
      001091 00               [12] 4344 	nop	
      001092 00               [12] 4345 	nop	
      001093 00               [12] 4346 	nop	
      001094 00               [12] 4347 	nop	
      001095 00               [12] 4348 	nop	
      001096 00               [12] 4349 	nop	
      001097 00               [12] 4350 	nop	
      001098 00               [12] 4351 	nop	
      001099 00               [12] 4352 	nop	
      00109A 00               [12] 4353 	nop	
      00109B 00               [12] 4354 	nop	
      00109C 00               [12] 4355 	nop	
      00109D 00               [12] 4356 	nop	
      00109E 00               [12] 4357 	nop	
      00109F 00               [12] 4358 	nop	
      0010A0 00               [12] 4359 	nop	
      0010A1 00               [12] 4360 	nop	
      0010A2 00               [12] 4361 	nop	
      0010A3 00               [12] 4362 	nop	
      0010A4 00               [12] 4363 	nop	
      0010A5 00               [12] 4364 	nop	
      0010A6 00               [12] 4365 	nop	
      0010A7 00               [12] 4366 	nop	
                                   4367 ;	../dshot.c:176: SAMPLE_BIT(b0, 0x08);
      0010A8 30 97 03         [24] 4368 	jnb	_P1_7,00142$
      0010AB 43 10 08         [24] 4369 	orl	_dshot_tel_read_raw21_b0_10000_130,#0x08
      0010AE                       4370 00142$:
      0010AE 00               [12] 4371 	nop	
      0010AF 00               [12] 4372 	nop	
      0010B0 00               [12] 4373 	nop	
      0010B1 00               [12] 4374 	nop	
      0010B2 00               [12] 4375 	nop	
      0010B3 00               [12] 4376 	nop	
      0010B4 00               [12] 4377 	nop	
      0010B5 00               [12] 4378 	nop	
      0010B6 00               [12] 4379 	nop	
      0010B7 00               [12] 4380 	nop	
      0010B8 00               [12] 4381 	nop	
      0010B9 00               [12] 4382 	nop	
      0010BA 00               [12] 4383 	nop	
      0010BB 00               [12] 4384 	nop	
      0010BC 00               [12] 4385 	nop	
      0010BD 00               [12] 4386 	nop	
      0010BE 00               [12] 4387 	nop	
      0010BF 00               [12] 4388 	nop	
      0010C0 00               [12] 4389 	nop	
      0010C1 00               [12] 4390 	nop	
      0010C2 00               [12] 4391 	nop	
      0010C3 00               [12] 4392 	nop	
      0010C4 00               [12] 4393 	nop	
      0010C5 00               [12] 4394 	nop	
      0010C6 00               [12] 4395 	nop	
      0010C7 00               [12] 4396 	nop	
      0010C8 00               [12] 4397 	nop	
      0010C9 00               [12] 4398 	nop	
      0010CA 00               [12] 4399 	nop	
      0010CB 00               [12] 4400 	nop	
      0010CC 00               [12] 4401 	nop	
      0010CD 00               [12] 4402 	nop	
      0010CE 00               [12] 4403 	nop	
      0010CF 00               [12] 4404 	nop	
      0010D0 00               [12] 4405 	nop	
      0010D1 00               [12] 4406 	nop	
      0010D2 00               [12] 4407 	nop	
      0010D3 00               [12] 4408 	nop	
      0010D4 00               [12] 4409 	nop	
      0010D5 00               [12] 4410 	nop	
      0010D6 00               [12] 4411 	nop	
      0010D7 00               [12] 4412 	nop	
      0010D8 00               [12] 4413 	nop	
      0010D9 00               [12] 4414 	nop	
      0010DA 00               [12] 4415 	nop	
      0010DB 00               [12] 4416 	nop	
      0010DC 00               [12] 4417 	nop	
      0010DD 00               [12] 4418 	nop	
                                   4419 ;	../dshot.c:177: SAMPLE_BIT(b0, 0x04);
      0010DE 30 97 03         [24] 4420 	jnb	_P1_7,00144$
      0010E1 43 10 04         [24] 4421 	orl	_dshot_tel_read_raw21_b0_10000_130,#0x04
      0010E4                       4422 00144$:
      0010E4 00               [12] 4423 	nop	
      0010E5 00               [12] 4424 	nop	
      0010E6 00               [12] 4425 	nop	
      0010E7 00               [12] 4426 	nop	
      0010E8 00               [12] 4427 	nop	
      0010E9 00               [12] 4428 	nop	
      0010EA 00               [12] 4429 	nop	
      0010EB 00               [12] 4430 	nop	
      0010EC 00               [12] 4431 	nop	
      0010ED 00               [12] 4432 	nop	
      0010EE 00               [12] 4433 	nop	
      0010EF 00               [12] 4434 	nop	
      0010F0 00               [12] 4435 	nop	
      0010F1 00               [12] 4436 	nop	
      0010F2 00               [12] 4437 	nop	
      0010F3 00               [12] 4438 	nop	
      0010F4 00               [12] 4439 	nop	
      0010F5 00               [12] 4440 	nop	
      0010F6 00               [12] 4441 	nop	
      0010F7 00               [12] 4442 	nop	
      0010F8 00               [12] 4443 	nop	
      0010F9 00               [12] 4444 	nop	
      0010FA 00               [12] 4445 	nop	
      0010FB 00               [12] 4446 	nop	
      0010FC 00               [12] 4447 	nop	
      0010FD 00               [12] 4448 	nop	
      0010FE 00               [12] 4449 	nop	
      0010FF 00               [12] 4450 	nop	
      001100 00               [12] 4451 	nop	
      001101 00               [12] 4452 	nop	
      001102 00               [12] 4453 	nop	
      001103 00               [12] 4454 	nop	
      001104 00               [12] 4455 	nop	
      001105 00               [12] 4456 	nop	
      001106 00               [12] 4457 	nop	
      001107 00               [12] 4458 	nop	
      001108 00               [12] 4459 	nop	
      001109 00               [12] 4460 	nop	
      00110A 00               [12] 4461 	nop	
      00110B 00               [12] 4462 	nop	
      00110C 00               [12] 4463 	nop	
      00110D 00               [12] 4464 	nop	
      00110E 00               [12] 4465 	nop	
      00110F 00               [12] 4466 	nop	
      001110 00               [12] 4467 	nop	
      001111 00               [12] 4468 	nop	
      001112 00               [12] 4469 	nop	
      001113 00               [12] 4470 	nop	
                                   4471 ;	../dshot.c:178: SAMPLE_BIT(b0, 0x02);
      001114 30 97 03         [24] 4472 	jnb	_P1_7,00146$
      001117 43 10 02         [24] 4473 	orl	_dshot_tel_read_raw21_b0_10000_130,#0x02
      00111A                       4474 00146$:
      00111A 00               [12] 4475 	nop	
      00111B 00               [12] 4476 	nop	
      00111C 00               [12] 4477 	nop	
      00111D 00               [12] 4478 	nop	
      00111E 00               [12] 4479 	nop	
      00111F 00               [12] 4480 	nop	
      001120 00               [12] 4481 	nop	
      001121 00               [12] 4482 	nop	
      001122 00               [12] 4483 	nop	
      001123 00               [12] 4484 	nop	
      001124 00               [12] 4485 	nop	
      001125 00               [12] 4486 	nop	
      001126 00               [12] 4487 	nop	
      001127 00               [12] 4488 	nop	
      001128 00               [12] 4489 	nop	
      001129 00               [12] 4490 	nop	
      00112A 00               [12] 4491 	nop	
      00112B 00               [12] 4492 	nop	
      00112C 00               [12] 4493 	nop	
      00112D 00               [12] 4494 	nop	
      00112E 00               [12] 4495 	nop	
      00112F 00               [12] 4496 	nop	
      001130 00               [12] 4497 	nop	
      001131 00               [12] 4498 	nop	
      001132 00               [12] 4499 	nop	
      001133 00               [12] 4500 	nop	
      001134 00               [12] 4501 	nop	
      001135 00               [12] 4502 	nop	
      001136 00               [12] 4503 	nop	
      001137 00               [12] 4504 	nop	
      001138 00               [12] 4505 	nop	
      001139 00               [12] 4506 	nop	
      00113A 00               [12] 4507 	nop	
      00113B 00               [12] 4508 	nop	
      00113C 00               [12] 4509 	nop	
      00113D 00               [12] 4510 	nop	
      00113E 00               [12] 4511 	nop	
      00113F 00               [12] 4512 	nop	
      001140 00               [12] 4513 	nop	
      001141 00               [12] 4514 	nop	
      001142 00               [12] 4515 	nop	
      001143 00               [12] 4516 	nop	
      001144 00               [12] 4517 	nop	
      001145 00               [12] 4518 	nop	
      001146 00               [12] 4519 	nop	
      001147 00               [12] 4520 	nop	
      001148 00               [12] 4521 	nop	
      001149 00               [12] 4522 	nop	
                                   4523 ;	../dshot.c:179: SAMPLE_BIT(b0, 0x01);
      00114A 30 97 03         [24] 4524 	jnb	_P1_7,00148$
      00114D 43 10 01         [24] 4525 	orl	_dshot_tel_read_raw21_b0_10000_130,#0x01
      001150                       4526 00148$:
      001150 00               [12] 4527 	nop	
      001151 00               [12] 4528 	nop	
      001152 00               [12] 4529 	nop	
      001153 00               [12] 4530 	nop	
      001154 00               [12] 4531 	nop	
      001155 00               [12] 4532 	nop	
      001156 00               [12] 4533 	nop	
      001157 00               [12] 4534 	nop	
      001158 00               [12] 4535 	nop	
      001159 00               [12] 4536 	nop	
      00115A 00               [12] 4537 	nop	
      00115B 00               [12] 4538 	nop	
      00115C 00               [12] 4539 	nop	
      00115D 00               [12] 4540 	nop	
      00115E 00               [12] 4541 	nop	
      00115F 00               [12] 4542 	nop	
      001160 00               [12] 4543 	nop	
      001161 00               [12] 4544 	nop	
      001162 00               [12] 4545 	nop	
      001163 00               [12] 4546 	nop	
      001164 00               [12] 4547 	nop	
      001165 00               [12] 4548 	nop	
      001166 00               [12] 4549 	nop	
      001167 00               [12] 4550 	nop	
      001168 00               [12] 4551 	nop	
      001169 00               [12] 4552 	nop	
      00116A 00               [12] 4553 	nop	
      00116B 00               [12] 4554 	nop	
      00116C 00               [12] 4555 	nop	
      00116D 00               [12] 4556 	nop	
      00116E 00               [12] 4557 	nop	
      00116F 00               [12] 4558 	nop	
      001170 00               [12] 4559 	nop	
      001171 00               [12] 4560 	nop	
      001172 00               [12] 4561 	nop	
      001173 00               [12] 4562 	nop	
      001174 00               [12] 4563 	nop	
      001175 00               [12] 4564 	nop	
      001176 00               [12] 4565 	nop	
      001177 00               [12] 4566 	nop	
      001178 00               [12] 4567 	nop	
      001179 00               [12] 4568 	nop	
      00117A 00               [12] 4569 	nop	
      00117B 00               [12] 4570 	nop	
      00117C 00               [12] 4571 	nop	
      00117D 00               [12] 4572 	nop	
      00117E 00               [12] 4573 	nop	
      00117F 00               [12] 4574 	nop	
                                   4575 ;	../dshot.c:181: EA = 1;
                                   4576 ;	assignBit
      001180 D2 AF            [12] 4577 	setb	_EA
                                   4578 ;	../dshot.c:184: return ((uint32_t)b2 << 16) | ((uint32_t)b1 << 8) | b0;
      001182 7C 00            [12] 4579 	mov	r4,#0x00
      001184 8C 02            [24] 4580 	mov	ar2,r4
      001186 8F 03            [24] 4581 	mov	ar3,r7
      001188 7F 00            [12] 4582 	mov	r7,#0x00
      00118A 8E 00            [24] 4583 	mov	ar0,r6
      00118C 79 00            [12] 4584 	mov	r1,#0x00
      00118E 7D 00            [12] 4585 	mov	r5,#0x00
      001190 8D 06            [24] 4586 	mov	ar6,r5
      001192 89 05            [24] 4587 	mov	ar5,r1
      001194 88 01            [24] 4588 	mov	ar1,r0
      001196 E4               [12] 4589 	clr	a
      001197 42 07            [12] 4590 	orl	ar7,a
      001199 E9               [12] 4591 	mov	a,r1
      00119A 42 04            [12] 4592 	orl	ar4,a
      00119C ED               [12] 4593 	mov	a,r5
      00119D 42 03            [12] 4594 	orl	ar3,a
      00119F EE               [12] 4595 	mov	a,r6
      0011A0 42 02            [12] 4596 	orl	ar2,a
      0011A2 A8 10            [24] 4597 	mov	r0,_dshot_tel_read_raw21_b0_10000_130
      0011A4 E4               [12] 4598 	clr	a
      0011A5 F9               [12] 4599 	mov	r1,a
      0011A6 FD               [12] 4600 	mov	r5,a
      0011A7 FE               [12] 4601 	mov	r6,a
      0011A8 E8               [12] 4602 	mov	a,r0
      0011A9 42 07            [12] 4603 	orl	ar7,a
      0011AB E9               [12] 4604 	mov	a,r1
      0011AC 42 04            [12] 4605 	orl	ar4,a
      0011AE ED               [12] 4606 	mov	a,r5
      0011AF 42 03            [12] 4607 	orl	ar3,a
      0011B1 EE               [12] 4608 	mov	a,r6
      0011B2 42 02            [12] 4609 	orl	ar2,a
      0011B4 8F 82            [24] 4610 	mov	dpl, r7
      0011B6 8C 83            [24] 4611 	mov	dph, r4
      0011B8 8B F0            [24] 4612 	mov	b, r3
      0011BA EA               [12] 4613 	mov	a, r2
                                   4614 ;	../dshot.c:185: }
      0011BB 22               [24] 4615 	ret
                                   4616 ;------------------------------------------------------------
                                   4617 ;Allocation info for local variables in function 'dshot_arm_nonblocking'
                                   4618 ;------------------------------------------------------------
                                   4619 ;ticks         Allocated with name '_dshot_arm_nonblocking_ticks_10000_175'
                                   4620 ;past_time     Allocated with name '_dshot_arm_nonblocking_past_time_10000_175'
                                   4621 ;time_now      Allocated to registers r7 
                                   4622 ;frame         Allocated to registers r5 r6 
                                   4623 ;------------------------------------------------------------
                                   4624 ;	../dshot.c:187: uint8_t dshot_arm_nonblocking(void)
                                   4625 ;	-----------------------------------------
                                   4626 ;	 function dshot_arm_nonblocking
                                   4627 ;	-----------------------------------------
      0011BC                       4628 _dshot_arm_nonblocking:
                                   4629 ;	../dshot.c:193: time_now = millis_tick - past_time;
      0011BC E5 22            [12] 4630 	mov	a,_millis_tick
      0011BE C3               [12] 4631 	clr	c
      0011BF 95 2D            [12] 4632 	subb	a,_dshot_arm_nonblocking_past_time_10000_175
      0011C1 FF               [12] 4633 	mov	r7,a
                                   4634 ;	../dshot.c:194: uint16_t frame = crc_calc(0, 0); // send 0 for arming
      0011C2 75 10 00         [24] 4635 	mov	_crc_calc_PARM_2,#0x00
      0011C5 90 00 00         [24] 4636 	mov	dptr,#0x0000
      0011C8 C0 07            [24] 4637 	push	ar7
      0011CA 12 02 77         [24] 4638 	lcall	_crc_calc
      0011CD AD 82            [24] 4639 	mov	r5, dpl
      0011CF AE 83            [24] 4640 	mov	r6, dph
      0011D1 D0 07            [24] 4641 	pop	ar7
                                   4642 ;	../dshot.c:196: if (time_now >= 5) // 5 ticks = 5 ms; frame frequency is around 200Hz
      0011D3 BF 05 00         [24] 4643 	cjne	r7,#0x05,00120$
      0011D6                       4644 00120$:
      0011D6 40 16            [24] 4645 	jc	00105$
                                   4646 ;	../dshot.c:198: past_time = millis_tick;
      0011D8 85 22 2D         [24] 4647 	mov	_dshot_arm_nonblocking_past_time_10000_175,_millis_tick
                                   4648 ;	../dshot.c:199: ticks++;
      0011DB 05 2C            [12] 4649 	inc	_dshot_arm_nonblocking_ticks_10000_175
                                   4650 ;	../dshot.c:201: if (ticks >= 200) // should be more than 300ms..200*5 is around 1s
      0011DD 74 38            [12] 4651 	mov	a,#0x100 - 0xc8
      0011DF 25 2C            [12] 4652 	add	a,_dshot_arm_nonblocking_ticks_10000_175
      0011E1 50 04            [24] 4653 	jnc	00102$
                                   4654 ;	../dshot.c:203: return 1;
      0011E3 75 82 01         [24] 4655 	mov	dpl, #0x01
      0011E6 22               [24] 4656 	ret
      0011E7                       4657 00102$:
                                   4658 ;	../dshot.c:207: send_dshot_frame(frame);
      0011E7 8D 82            [24] 4659 	mov	dpl, r5
      0011E9 8E 83            [24] 4660 	mov	dph, r6
      0011EB 12 02 E2         [24] 4661 	lcall	_send_dshot_frame
      0011EE                       4662 00105$:
                                   4663 ;	../dshot.c:210: return 0;
      0011EE 75 82 00         [24] 4664 	mov	dpl, #0x00
                                   4665 ;	../dshot.c:211: }
      0011F1 22               [24] 4666 	ret
                                   4667 ;------------------------------------------------------------
                                   4668 ;Allocation info for local variables in function 'i2c_start'
                                   4669 ;------------------------------------------------------------
                                   4670 ;	../i2c.c:6: void i2c_start(void)
                                   4671 ;	-----------------------------------------
                                   4672 ;	 function i2c_start
                                   4673 ;	-----------------------------------------
      0011F2                       4674 _i2c_start:
                                   4675 ;	../i2c.c:9: SDA = 1;
                                   4676 ;	assignBit
      0011F2 D2 95            [12] 4677 	setb	_P1_5
                                   4678 ;	../i2c.c:10: SCL = 1;
                                   4679 ;	assignBit
      0011F4 D2 94            [12] 4680 	setb	_P1_4
                                   4681 ;	../i2c.c:11: I2C_delay();
      0011F6 00               [12] 4682 	nop	
      0011F7 00               [12] 4683 	nop	
      0011F8 00               [12] 4684 	nop	
      0011F9 00               [12] 4685 	nop	
      0011FA 00               [12] 4686 	nop	
      0011FB 00               [12] 4687 	nop	
      0011FC 00               [12] 4688 	nop	
      0011FD 00               [12] 4689 	nop	
      0011FE 00               [12] 4690 	nop	
      0011FF 00               [12] 4691 	nop	
      001200 00               [12] 4692 	nop	
      001201 00               [12] 4693 	nop	
      001202 00               [12] 4694 	nop	
      001203 00               [12] 4695 	nop	
      001204 00               [12] 4696 	nop	
      001205 00               [12] 4697 	nop	
      001206 00               [12] 4698 	nop	
      001207 00               [12] 4699 	nop	
      001208 00               [12] 4700 	nop	
      001209 00               [12] 4701 	nop	
      00120A 00               [12] 4702 	nop	
      00120B 00               [12] 4703 	nop	
      00120C 00               [12] 4704 	nop	
      00120D 00               [12] 4705 	nop	
      00120E 00               [12] 4706 	nop	
      00120F 00               [12] 4707 	nop	
      001210 00               [12] 4708 	nop	
                                   4709 ;	../i2c.c:12: SDA = 0;     // toggle SDA low
                                   4710 ;	assignBit
      001211 C2 95            [12] 4711 	clr	_P1_5
                                   4712 ;	../i2c.c:13: I2C_delay(); // wait for 1Hz
      001213 00               [12] 4713 	nop	
      001214 00               [12] 4714 	nop	
      001215 00               [12] 4715 	nop	
      001216 00               [12] 4716 	nop	
      001217 00               [12] 4717 	nop	
      001218 00               [12] 4718 	nop	
      001219 00               [12] 4719 	nop	
      00121A 00               [12] 4720 	nop	
      00121B 00               [12] 4721 	nop	
      00121C 00               [12] 4722 	nop	
      00121D 00               [12] 4723 	nop	
      00121E 00               [12] 4724 	nop	
      00121F 00               [12] 4725 	nop	
      001220 00               [12] 4726 	nop	
      001221 00               [12] 4727 	nop	
      001222 00               [12] 4728 	nop	
      001223 00               [12] 4729 	nop	
      001224 00               [12] 4730 	nop	
      001225 00               [12] 4731 	nop	
      001226 00               [12] 4732 	nop	
      001227 00               [12] 4733 	nop	
      001228 00               [12] 4734 	nop	
      001229 00               [12] 4735 	nop	
      00122A 00               [12] 4736 	nop	
      00122B 00               [12] 4737 	nop	
      00122C 00               [12] 4738 	nop	
      00122D 00               [12] 4739 	nop	
                                   4740 ;	../i2c.c:14: SCL = 0;     // then toggle SCL 0 to claim the bus
                                   4741 ;	assignBit
      00122E C2 94            [12] 4742 	clr	_P1_4
                                   4743 ;	../i2c.c:15: }
      001230 22               [24] 4744 	ret
                                   4745 ;------------------------------------------------------------
                                   4746 ;Allocation info for local variables in function 'i2c_stop'
                                   4747 ;------------------------------------------------------------
                                   4748 ;	../i2c.c:17: void i2c_stop(void)
                                   4749 ;	-----------------------------------------
                                   4750 ;	 function i2c_stop
                                   4751 ;	-----------------------------------------
      001231                       4752 _i2c_stop:
                                   4753 ;	../i2c.c:19: SDA = 0;
                                   4754 ;	assignBit
      001231 C2 95            [12] 4755 	clr	_P1_5
                                   4756 ;	../i2c.c:20: I2C_delay();
      001233 00               [12] 4757 	nop	
      001234 00               [12] 4758 	nop	
      001235 00               [12] 4759 	nop	
      001236 00               [12] 4760 	nop	
      001237 00               [12] 4761 	nop	
      001238 00               [12] 4762 	nop	
      001239 00               [12] 4763 	nop	
      00123A 00               [12] 4764 	nop	
      00123B 00               [12] 4765 	nop	
      00123C 00               [12] 4766 	nop	
      00123D 00               [12] 4767 	nop	
      00123E 00               [12] 4768 	nop	
      00123F 00               [12] 4769 	nop	
      001240 00               [12] 4770 	nop	
      001241 00               [12] 4771 	nop	
      001242 00               [12] 4772 	nop	
      001243 00               [12] 4773 	nop	
      001244 00               [12] 4774 	nop	
      001245 00               [12] 4775 	nop	
      001246 00               [12] 4776 	nop	
      001247 00               [12] 4777 	nop	
      001248 00               [12] 4778 	nop	
      001249 00               [12] 4779 	nop	
      00124A 00               [12] 4780 	nop	
      00124B 00               [12] 4781 	nop	
      00124C 00               [12] 4782 	nop	
      00124D 00               [12] 4783 	nop	
                                   4784 ;	../i2c.c:21: SCL = 1;     // toggle SCL high
                                   4785 ;	assignBit
      00124E D2 94            [12] 4786 	setb	_P1_4
                                   4787 ;	../i2c.c:22: I2C_delay(); // wait
      001250 00               [12] 4788 	nop	
      001251 00               [12] 4789 	nop	
      001252 00               [12] 4790 	nop	
      001253 00               [12] 4791 	nop	
      001254 00               [12] 4792 	nop	
      001255 00               [12] 4793 	nop	
      001256 00               [12] 4794 	nop	
      001257 00               [12] 4795 	nop	
      001258 00               [12] 4796 	nop	
      001259 00               [12] 4797 	nop	
      00125A 00               [12] 4798 	nop	
      00125B 00               [12] 4799 	nop	
      00125C 00               [12] 4800 	nop	
      00125D 00               [12] 4801 	nop	
      00125E 00               [12] 4802 	nop	
      00125F 00               [12] 4803 	nop	
      001260 00               [12] 4804 	nop	
      001261 00               [12] 4805 	nop	
      001262 00               [12] 4806 	nop	
      001263 00               [12] 4807 	nop	
      001264 00               [12] 4808 	nop	
      001265 00               [12] 4809 	nop	
      001266 00               [12] 4810 	nop	
      001267 00               [12] 4811 	nop	
      001268 00               [12] 4812 	nop	
      001269 00               [12] 4813 	nop	
      00126A 00               [12] 4814 	nop	
                                   4815 ;	../i2c.c:23: SDA = 1;     // then toggle SDA high to signal end of transmission
                                   4816 ;	assignBit
      00126B D2 95            [12] 4817 	setb	_P1_5
                                   4818 ;	../i2c.c:24: }
      00126D 22               [24] 4819 	ret
                                   4820 ;------------------------------------------------------------
                                   4821 ;Allocation info for local variables in function 'i2c_write'
                                   4822 ;------------------------------------------------------------
                                   4823 ;byte          Allocated to registers r7 
                                   4824 ;i             Allocated to registers r6 
                                   4825 ;ack           Allocated to registers 
                                   4826 ;------------------------------------------------------------
                                   4827 ;	../i2c.c:26: uint8_t i2c_write(uint8_t byte)
                                   4828 ;	-----------------------------------------
                                   4829 ;	 function i2c_write
                                   4830 ;	-----------------------------------------
      00126E                       4831 _i2c_write:
      00126E AF 82            [24] 4832 	mov	r7, dpl
                                   4833 ;	../i2c.c:29: for (uint8_t i = 0; i < 8; i++) // send address
      001270 7E 00            [12] 4834 	mov	r6,#0x00
      001272                       4835 00103$:
      001272 BE 08 00         [24] 4836 	cjne	r6,#0x08,00120$
      001275                       4837 00120$:
      001275 50 34            [24] 4838 	jnc	00101$
                                   4839 ;	../i2c.c:31: SDA = (0x80 & byte) ? 1 : 0; // set SDA state using a mask
      001277 8F 05            [24] 4840 	mov	ar5,r7
      001279 53 05 80         [24] 4841 	anl	ar5,#0x80
                                   4842 ;	assignBit
      00127C ED               [12] 4843 	mov	a,r5
      00127D 24 FF            [12] 4844 	add	a,#0xff
      00127F 92 95            [24] 4845 	mov	_P1_5,c
                                   4846 ;	../i2c.c:32: byte <<= 1;                  // shift the MSB by 1 bit
      001281 EF               [12] 4847 	mov	a,r7
      001282 2F               [12] 4848 	add	a,r7
      001283 FF               [12] 4849 	mov	r7,a
                                   4850 ;	../i2c.c:33: NOP5();
      001284 00               [12] 4851 	nop	
      001285 00               [12] 4852 	nop	
      001286 00               [12] 4853 	nop	
      001287 00               [12] 4854 	nop	
      001288 00               [12] 4855 	nop	
                                   4856 ;	../i2c.c:34: SCL = 1;     // toggle SCL high
                                   4857 ;	assignBit
      001289 D2 94            [12] 4858 	setb	_P1_4
                                   4859 ;	../i2c.c:35: I2C_delay(); // wait for 1Hz
      00128B 00               [12] 4860 	nop	
      00128C 00               [12] 4861 	nop	
      00128D 00               [12] 4862 	nop	
      00128E 00               [12] 4863 	nop	
      00128F 00               [12] 4864 	nop	
      001290 00               [12] 4865 	nop	
      001291 00               [12] 4866 	nop	
      001292 00               [12] 4867 	nop	
      001293 00               [12] 4868 	nop	
      001294 00               [12] 4869 	nop	
      001295 00               [12] 4870 	nop	
      001296 00               [12] 4871 	nop	
      001297 00               [12] 4872 	nop	
      001298 00               [12] 4873 	nop	
      001299 00               [12] 4874 	nop	
      00129A 00               [12] 4875 	nop	
      00129B 00               [12] 4876 	nop	
      00129C 00               [12] 4877 	nop	
      00129D 00               [12] 4878 	nop	
      00129E 00               [12] 4879 	nop	
      00129F 00               [12] 4880 	nop	
      0012A0 00               [12] 4881 	nop	
      0012A1 00               [12] 4882 	nop	
      0012A2 00               [12] 4883 	nop	
      0012A3 00               [12] 4884 	nop	
      0012A4 00               [12] 4885 	nop	
      0012A5 00               [12] 4886 	nop	
                                   4887 ;	../i2c.c:36: SCL = 0;     // toggle SCL low
                                   4888 ;	assignBit
      0012A6 C2 94            [12] 4889 	clr	_P1_4
                                   4890 ;	../i2c.c:29: for (uint8_t i = 0; i < 8; i++) // send address
      0012A8 0E               [12] 4891 	inc	r6
      0012A9 80 C7            [24] 4892 	sjmp	00103$
      0012AB                       4893 00101$:
                                   4894 ;	../i2c.c:39: SDA = 1;
                                   4895 ;	assignBit
      0012AB D2 95            [12] 4896 	setb	_P1_5
                                   4897 ;	../i2c.c:40: SCL = 1;
                                   4898 ;	assignBit
      0012AD D2 94            [12] 4899 	setb	_P1_4
                                   4900 ;	../i2c.c:41: I2C_delay();
      0012AF 00               [12] 4901 	nop	
      0012B0 00               [12] 4902 	nop	
      0012B1 00               [12] 4903 	nop	
      0012B2 00               [12] 4904 	nop	
      0012B3 00               [12] 4905 	nop	
      0012B4 00               [12] 4906 	nop	
      0012B5 00               [12] 4907 	nop	
      0012B6 00               [12] 4908 	nop	
      0012B7 00               [12] 4909 	nop	
      0012B8 00               [12] 4910 	nop	
      0012B9 00               [12] 4911 	nop	
      0012BA 00               [12] 4912 	nop	
      0012BB 00               [12] 4913 	nop	
      0012BC 00               [12] 4914 	nop	
      0012BD 00               [12] 4915 	nop	
      0012BE 00               [12] 4916 	nop	
      0012BF 00               [12] 4917 	nop	
      0012C0 00               [12] 4918 	nop	
      0012C1 00               [12] 4919 	nop	
      0012C2 00               [12] 4920 	nop	
      0012C3 00               [12] 4921 	nop	
      0012C4 00               [12] 4922 	nop	
      0012C5 00               [12] 4923 	nop	
      0012C6 00               [12] 4924 	nop	
      0012C7 00               [12] 4925 	nop	
      0012C8 00               [12] 4926 	nop	
      0012C9 00               [12] 4927 	nop	
                                   4928 ;	../i2c.c:42: uint8_t ack = !SDA; // read SDA pins and assign inverted ACK (gpio pin should be configured as quasi)
      0012CA A2 95            [12] 4929 	mov	c,_P1_5
      0012CC B3               [12] 4930 	cpl	c
      0012CD 92 00            [24] 4931 	mov  _i2c_write_sloc0_1_0,c
      0012CF E4               [12] 4932 	clr	a
      0012D0 33               [12] 4933 	rlc	a
      0012D1 F5 82            [12] 4934 	mov	dpl,a
                                   4935 ;	../i2c.c:43: SCL = 0;
                                   4936 ;	assignBit
      0012D3 C2 94            [12] 4937 	clr	_P1_4
                                   4938 ;	../i2c.c:44: return ack;
                                   4939 ;	../i2c.c:45: }
      0012D5 22               [24] 4940 	ret
                                   4941 ;------------------------------------------------------------
                                   4942 ;Allocation info for local variables in function 'i2c_write32'
                                   4943 ;------------------------------------------------------------
                                   4944 ;wide_byte     Allocated to registers r4 r5 r6 r7 
                                   4945 ;ack           Allocated to registers 
                                   4946 ;------------------------------------------------------------
                                   4947 ;	../i2c.c:47: uint8_t i2c_write32(uint32_t wide_byte)
                                   4948 ;	-----------------------------------------
                                   4949 ;	 function i2c_write32
                                   4950 ;	-----------------------------------------
      0012D6                       4951 _i2c_write32:
      0012D6 AC 82            [24] 4952 	mov	r4,dpl
      0012D8 AD 83            [24] 4953 	mov	r5,dph
      0012DA AE F0            [24] 4954 	mov	r6,b
      0012DC FF               [12] 4955 	mov	r7,a
                                   4956 ;	../i2c.c:51: i2c_start();
      0012DD C0 07            [24] 4957 	push	ar7
      0012DF C0 06            [24] 4958 	push	ar6
      0012E1 C0 05            [24] 4959 	push	ar5
      0012E3 C0 04            [24] 4960 	push	ar4
      0012E5 12 11 F2         [24] 4961 	lcall	_i2c_start
                                   4962 ;	../i2c.c:52: i2c_write(0x55); // Dummy byte for testing
      0012E8 75 82 55         [24] 4963 	mov	dpl, #0x55
      0012EB 12 12 6E         [24] 4964 	lcall	_i2c_write
      0012EE D0 04            [24] 4965 	pop	ar4
      0012F0 D0 05            [24] 4966 	pop	ar5
      0012F2 D0 06            [24] 4967 	pop	ar6
      0012F4 D0 07            [24] 4968 	pop	ar7
                                   4969 ;	../i2c.c:53: i2c_write((uint8_t)(wide_byte >> 24)); // byte 3 (MSB)
      0012F6 8F 82            [24] 4970 	mov	dpl,r7
      0012F8 C0 07            [24] 4971 	push	ar7
      0012FA C0 06            [24] 4972 	push	ar6
      0012FC C0 05            [24] 4973 	push	ar5
      0012FE C0 04            [24] 4974 	push	ar4
      001300 12 12 6E         [24] 4975 	lcall	_i2c_write
      001303 D0 04            [24] 4976 	pop	ar4
      001305 D0 05            [24] 4977 	pop	ar5
      001307 D0 06            [24] 4978 	pop	ar6
                                   4979 ;	../i2c.c:54: i2c_write((uint8_t)(wide_byte >> 16)); // byte 2
      001309 8E 82            [24] 4980 	mov	dpl,r6
      00130B C0 06            [24] 4981 	push	ar6
      00130D C0 05            [24] 4982 	push	ar5
      00130F C0 04            [24] 4983 	push	ar4
      001311 12 12 6E         [24] 4984 	lcall	_i2c_write
      001314 D0 04            [24] 4985 	pop	ar4
      001316 D0 05            [24] 4986 	pop	ar5
                                   4987 ;	../i2c.c:55: i2c_write((uint8_t)(wide_byte >> 8));  // byte 1
      001318 8D 82            [24] 4988 	mov	dpl,r5
      00131A C0 05            [24] 4989 	push	ar5
      00131C C0 04            [24] 4990 	push	ar4
      00131E 12 12 6E         [24] 4991 	lcall	_i2c_write
      001321 D0 04            [24] 4992 	pop	ar4
      001323 D0 05            [24] 4993 	pop	ar5
      001325 D0 06            [24] 4994 	pop	ar6
      001327 D0 07            [24] 4995 	pop	ar7
                                   4996 ;	../i2c.c:56: i2c_write((uint8_t)(wide_byte));       // byte 0 (LSB)
      001329 8C 82            [24] 4997 	mov	dpl,r4
      00132B 12 12 6E         [24] 4998 	lcall	_i2c_write
                                   4999 ;	../i2c.c:57: i2c_stop();
      00132E 12 12 31         [24] 5000 	lcall	_i2c_stop
                                   5001 ;	../i2c.c:58: return ack; // 1 only if every byte was ACKed
      001331 75 82 01         [24] 5002 	mov	dpl, #0x01
                                   5003 ;	../i2c.c:59: }
      001334 22               [24] 5004 	ret
                                   5005 ;------------------------------------------------------------
                                   5006 ;Allocation info for local variables in function 'oled_cmd'
                                   5007 ;------------------------------------------------------------
                                   5008 ;c             Allocated to registers r7 
                                   5009 ;------------------------------------------------------------
                                   5010 ;	../oled.c:11: void oled_cmd(uint8_t c)
                                   5011 ;	-----------------------------------------
                                   5012 ;	 function oled_cmd
                                   5013 ;	-----------------------------------------
      001335                       5014 _oled_cmd:
      001335 AF 82            [24] 5015 	mov	r7, dpl
                                   5016 ;	../oled.c:13: i2c_start();
      001337 C0 07            [24] 5017 	push	ar7
      001339 12 11 F2         [24] 5018 	lcall	_i2c_start
                                   5019 ;	../oled.c:14: i2c_write(OLED_ADDR);
      00133C 75 82 78         [24] 5020 	mov	dpl, #0x78
      00133F 12 12 6E         [24] 5021 	lcall	_i2c_write
                                   5022 ;	../oled.c:15: i2c_write(0x00); // control byte: next byte is a command
      001342 75 82 00         [24] 5023 	mov	dpl, #0x00
      001345 12 12 6E         [24] 5024 	lcall	_i2c_write
      001348 D0 07            [24] 5025 	pop	ar7
                                   5026 ;	../oled.c:16: i2c_write(c);
      00134A 8F 82            [24] 5027 	mov	dpl, r7
      00134C 12 12 6E         [24] 5028 	lcall	_i2c_write
                                   5029 ;	../oled.c:17: i2c_stop();
                                   5030 ;	../oled.c:18: }
      00134F 02 12 31         [24] 5031 	ljmp	_i2c_stop
                                   5032 ;------------------------------------------------------------
                                   5033 ;Allocation info for local variables in function 'oled_init'
                                   5034 ;------------------------------------------------------------
                                   5035 ;	../oled.c:20: void oled_init(void)
                                   5036 ;	-----------------------------------------
                                   5037 ;	 function oled_init
                                   5038 ;	-----------------------------------------
      001352                       5039 _oled_init:
                                   5040 ;	../oled.c:23: oled_cmd(0xAE); // display off
      001352 75 82 AE         [24] 5041 	mov	dpl, #0xae
      001355 12 13 35         [24] 5042 	lcall	_oled_cmd
                                   5043 ;	../oled.c:24: oled_cmd(0xD5);
      001358 75 82 D5         [24] 5044 	mov	dpl, #0xd5
      00135B 12 13 35         [24] 5045 	lcall	_oled_cmd
                                   5046 ;	../oled.c:25: oled_cmd(0x80); // clock divide / oscillator
      00135E 75 82 80         [24] 5047 	mov	dpl, #0x80
      001361 12 13 35         [24] 5048 	lcall	_oled_cmd
                                   5049 ;	../oled.c:26: oled_cmd(0xA8);
      001364 75 82 A8         [24] 5050 	mov	dpl, #0xa8
      001367 12 13 35         [24] 5051 	lcall	_oled_cmd
                                   5052 ;	../oled.c:27: oled_cmd(0x3F); // multiplex ratio = 64 rows
      00136A 75 82 3F         [24] 5053 	mov	dpl, #0x3f
      00136D 12 13 35         [24] 5054 	lcall	_oled_cmd
                                   5055 ;	../oled.c:28: oled_cmd(0xD3);
      001370 75 82 D3         [24] 5056 	mov	dpl, #0xd3
      001373 12 13 35         [24] 5057 	lcall	_oled_cmd
                                   5058 ;	../oled.c:29: oled_cmd(0x00); // display offset = 0
      001376 75 82 00         [24] 5059 	mov	dpl, #0x00
      001379 12 13 35         [24] 5060 	lcall	_oled_cmd
                                   5061 ;	../oled.c:30: oled_cmd(0x40); // start line = 0
      00137C 75 82 40         [24] 5062 	mov	dpl, #0x40
      00137F 12 13 35         [24] 5063 	lcall	_oled_cmd
                                   5064 ;	../oled.c:31: oled_cmd(0x8D);
      001382 75 82 8D         [24] 5065 	mov	dpl, #0x8d
      001385 12 13 35         [24] 5066 	lcall	_oled_cmd
                                   5067 ;	../oled.c:32: oled_cmd(0x14); // charge pump ON
      001388 75 82 14         [24] 5068 	mov	dpl, #0x14
      00138B 12 13 35         [24] 5069 	lcall	_oled_cmd
                                   5070 ;	../oled.c:33: oled_cmd(0x20);
      00138E 75 82 20         [24] 5071 	mov	dpl, #0x20
      001391 12 13 35         [24] 5072 	lcall	_oled_cmd
                                   5073 ;	../oled.c:34: oled_cmd(0x00); // horizontal addressing mode
      001394 75 82 00         [24] 5074 	mov	dpl, #0x00
      001397 12 13 35         [24] 5075 	lcall	_oled_cmd
                                   5076 ;	../oled.c:35: oled_cmd(0xA1); // segment remap (flip X)
      00139A 75 82 A1         [24] 5077 	mov	dpl, #0xa1
      00139D 12 13 35         [24] 5078 	lcall	_oled_cmd
                                   5079 ;	../oled.c:36: oled_cmd(0xC8); // COM scan direction (flip Y)
      0013A0 75 82 C8         [24] 5080 	mov	dpl, #0xc8
      0013A3 12 13 35         [24] 5081 	lcall	_oled_cmd
                                   5082 ;	../oled.c:37: oled_cmd(0xDA);
      0013A6 75 82 DA         [24] 5083 	mov	dpl, #0xda
      0013A9 12 13 35         [24] 5084 	lcall	_oled_cmd
                                   5085 ;	../oled.c:38: oled_cmd(0x12); // COM pins config
      0013AC 75 82 12         [24] 5086 	mov	dpl, #0x12
      0013AF 12 13 35         [24] 5087 	lcall	_oled_cmd
                                   5088 ;	../oled.c:39: oled_cmd(0x81);
      0013B2 75 82 81         [24] 5089 	mov	dpl, #0x81
      0013B5 12 13 35         [24] 5090 	lcall	_oled_cmd
                                   5091 ;	../oled.c:40: oled_cmd(0xCF); // contrast
      0013B8 75 82 CF         [24] 5092 	mov	dpl, #0xcf
      0013BB 12 13 35         [24] 5093 	lcall	_oled_cmd
                                   5094 ;	../oled.c:41: oled_cmd(0xD9);
      0013BE 75 82 D9         [24] 5095 	mov	dpl, #0xd9
      0013C1 12 13 35         [24] 5096 	lcall	_oled_cmd
                                   5097 ;	../oled.c:42: oled_cmd(0xF1); // pre-charge period
      0013C4 75 82 F1         [24] 5098 	mov	dpl, #0xf1
      0013C7 12 13 35         [24] 5099 	lcall	_oled_cmd
                                   5100 ;	../oled.c:43: oled_cmd(0xDB);
      0013CA 75 82 DB         [24] 5101 	mov	dpl, #0xdb
      0013CD 12 13 35         [24] 5102 	lcall	_oled_cmd
                                   5103 ;	../oled.c:44: oled_cmd(0x40); // VCOMH deselect level
      0013D0 75 82 40         [24] 5104 	mov	dpl, #0x40
      0013D3 12 13 35         [24] 5105 	lcall	_oled_cmd
                                   5106 ;	../oled.c:45: oled_cmd(0xA4); // output follows RAM contents
      0013D6 75 82 A4         [24] 5107 	mov	dpl, #0xa4
      0013D9 12 13 35         [24] 5108 	lcall	_oled_cmd
                                   5109 ;	../oled.c:46: oled_cmd(0xA6); // normal (not inverted)
      0013DC 75 82 A6         [24] 5110 	mov	dpl, #0xa6
      0013DF 12 13 35         [24] 5111 	lcall	_oled_cmd
                                   5112 ;	../oled.c:47: oled_cmd(0xAF); // display ON
      0013E2 75 82 AF         [24] 5113 	mov	dpl, #0xaf
                                   5114 ;	../oled.c:48: }
      0013E5 02 13 35         [24] 5115 	ljmp	_oled_cmd
                                   5116 ;------------------------------------------------------------
                                   5117 ;Allocation info for local variables in function 'oled_set_cursor'
                                   5118 ;------------------------------------------------------------
                                   5119 ;col           Allocated with name '_oled_set_cursor_PARM_2'
                                   5120 ;page          Allocated to registers r7 
                                   5121 ;------------------------------------------------------------
                                   5122 ;	../oled.c:50: void oled_set_cursor(uint8_t page, uint8_t col)
                                   5123 ;	-----------------------------------------
                                   5124 ;	 function oled_set_cursor
                                   5125 ;	-----------------------------------------
      0013E8                       5126 _oled_set_cursor:
      0013E8 AF 82            [24] 5127 	mov	r7, dpl
                                   5128 ;	../oled.c:52: i2c_start();
      0013EA C0 07            [24] 5129 	push	ar7
      0013EC 12 11 F2         [24] 5130 	lcall	_i2c_start
                                   5131 ;	../oled.c:53: i2c_write(OLED_ADDR);
      0013EF 75 82 78         [24] 5132 	mov	dpl, #0x78
      0013F2 12 12 6E         [24] 5133 	lcall	_i2c_write
                                   5134 ;	../oled.c:54: i2c_write(0x00); // commands follow
      0013F5 75 82 00         [24] 5135 	mov	dpl, #0x00
      0013F8 12 12 6E         [24] 5136 	lcall	_i2c_write
                                   5137 ;	../oled.c:55: i2c_write(0x21); // column range
      0013FB 75 82 21         [24] 5138 	mov	dpl, #0x21
      0013FE 12 12 6E         [24] 5139 	lcall	_i2c_write
                                   5140 ;	../oled.c:56: i2c_write(col);
      001401 85 2E 82         [24] 5141 	mov	dpl, _oled_set_cursor_PARM_2
      001404 12 12 6E         [24] 5142 	lcall	_i2c_write
                                   5143 ;	../oled.c:57: i2c_write(127);
      001407 75 82 7F         [24] 5144 	mov	dpl, #0x7f
      00140A 12 12 6E         [24] 5145 	lcall	_i2c_write
                                   5146 ;	../oled.c:58: i2c_write(0x22); // page range
      00140D 75 82 22         [24] 5147 	mov	dpl, #0x22
      001410 12 12 6E         [24] 5148 	lcall	_i2c_write
      001413 D0 07            [24] 5149 	pop	ar7
                                   5150 ;	../oled.c:59: i2c_write(page);
      001415 8F 82            [24] 5151 	mov	dpl, r7
      001417 12 12 6E         [24] 5152 	lcall	_i2c_write
                                   5153 ;	../oled.c:60: i2c_write(7);
      00141A 75 82 07         [24] 5154 	mov	dpl, #0x07
      00141D 12 12 6E         [24] 5155 	lcall	_i2c_write
                                   5156 ;	../oled.c:61: i2c_stop();
                                   5157 ;	../oled.c:62: }
      001420 02 12 31         [24] 5158 	ljmp	_i2c_stop
                                   5159 ;------------------------------------------------------------
                                   5160 ;Allocation info for local variables in function 'oled_clear'
                                   5161 ;------------------------------------------------------------
                                   5162 ;i             Allocated to registers r6 r7 
                                   5163 ;------------------------------------------------------------
                                   5164 ;	../oled.c:64: void oled_clear(void)
                                   5165 ;	-----------------------------------------
                                   5166 ;	 function oled_clear
                                   5167 ;	-----------------------------------------
      001423                       5168 _oled_clear:
                                   5169 ;	../oled.c:66: oled_set_cursor(0, 0);
      001423 75 2E 00         [24] 5170 	mov	_oled_set_cursor_PARM_2,#0x00
      001426 75 82 00         [24] 5171 	mov	dpl, #0x00
      001429 12 13 E8         [24] 5172 	lcall	_oled_set_cursor
                                   5173 ;	../oled.c:67: i2c_start();
      00142C 12 11 F2         [24] 5174 	lcall	_i2c_start
                                   5175 ;	../oled.c:68: i2c_write(OLED_ADDR);
      00142F 75 82 78         [24] 5176 	mov	dpl, #0x78
      001432 12 12 6E         [24] 5177 	lcall	_i2c_write
                                   5178 ;	../oled.c:69: i2c_write(0x40); // data follows
      001435 75 82 40         [24] 5179 	mov	dpl, #0x40
      001438 12 12 6E         [24] 5180 	lcall	_i2c_write
                                   5181 ;	../oled.c:70: for (uint16_t i = 0; i < 1024; i++)
      00143B 7E 00            [12] 5182 	mov	r6,#0x00
      00143D 7F 00            [12] 5183 	mov	r7,#0x00
      00143F                       5184 00103$:
      00143F 8E 04            [24] 5185 	mov	ar4,r6
      001441 8F 05            [24] 5186 	mov	ar5,r7
      001443 74 FC            [12] 5187 	mov	a,#0x100 - 0x04
      001445 2D               [12] 5188 	add	a,r5
      001446 40 15            [24] 5189 	jc	00101$
                                   5190 ;	../oled.c:71: i2c_write(0x00);
      001448 75 82 00         [24] 5191 	mov	dpl, #0x00
      00144B C0 07            [24] 5192 	push	ar7
      00144D C0 06            [24] 5193 	push	ar6
      00144F 12 12 6E         [24] 5194 	lcall	_i2c_write
      001452 D0 06            [24] 5195 	pop	ar6
      001454 D0 07            [24] 5196 	pop	ar7
                                   5197 ;	../oled.c:70: for (uint16_t i = 0; i < 1024; i++)
      001456 0E               [12] 5198 	inc	r6
      001457 BE 00 E5         [24] 5199 	cjne	r6,#0x00,00103$
      00145A 0F               [12] 5200 	inc	r7
      00145B 80 E2            [24] 5201 	sjmp	00103$
      00145D                       5202 00101$:
                                   5203 ;	../oled.c:72: i2c_stop();
                                   5204 ;	../oled.c:73: }
      00145D 02 12 31         [24] 5205 	ljmp	_i2c_stop
                                   5206 ;------------------------------------------------------------
                                   5207 ;Allocation info for local variables in function 'oled_putc'
                                   5208 ;------------------------------------------------------------
                                   5209 ;idx           Allocated to registers r7 
                                   5210 ;ptr_index     Allocated to registers r6 r7 
                                   5211 ;i             Allocated to registers r5 
                                   5212 ;------------------------------------------------------------
                                   5213 ;	../oled.c:74: void oled_putc(uint8_t idx) // idx = row index in the table
                                   5214 ;	-----------------------------------------
                                   5215 ;	 function oled_putc
                                   5216 ;	-----------------------------------------
      001460                       5217 _oled_putc:
      001460 AF 82            [24] 5218 	mov	r7, dpl
                                   5219 ;	../oled.c:76: uint16_t ptr_index = (idx - 32) * 5;
      001462 7E 00            [12] 5220 	mov	r6,#0x00
      001464 EF               [12] 5221 	mov	a,r7
      001465 24 E0            [12] 5222 	add	a,#0xe0
      001467 F5 10            [12] 5223 	mov	__mulint_PARM_2,a
      001469 EE               [12] 5224 	mov	a,r6
      00146A 34 FF            [12] 5225 	addc	a,#0xff
      00146C F5 11            [12] 5226 	mov	(__mulint_PARM_2 + 1),a
      00146E 90 00 05         [24] 5227 	mov	dptr,#0x0005
      001471 12 17 2B         [24] 5228 	lcall	__mulint
      001474 AE 82            [24] 5229 	mov	r6, dpl
      001476 AF 83            [24] 5230 	mov	r7, dph
                                   5231 ;	../oled.c:77: i2c_start();
      001478 C0 07            [24] 5232 	push	ar7
      00147A C0 06            [24] 5233 	push	ar6
      00147C 12 11 F2         [24] 5234 	lcall	_i2c_start
                                   5235 ;	../oled.c:78: i2c_write(OLED_ADDR);
      00147F 75 82 78         [24] 5236 	mov	dpl, #0x78
      001482 12 12 6E         [24] 5237 	lcall	_i2c_write
                                   5238 ;	../oled.c:79: i2c_write(0x40);
      001485 75 82 40         [24] 5239 	mov	dpl, #0x40
      001488 12 12 6E         [24] 5240 	lcall	_i2c_write
      00148B D0 06            [24] 5241 	pop	ar6
      00148D D0 07            [24] 5242 	pop	ar7
                                   5243 ;	../oled.c:80: for (uint8_t i = 0; i < 5; i++)
      00148F 7D 00            [12] 5244 	mov	r5,#0x00
      001491                       5245 00103$:
      001491 BD 05 00         [24] 5246 	cjne	r5,#0x05,00120$
      001494                       5247 00120$:
      001494 50 2D            [24] 5248 	jnc	00101$
                                   5249 ;	../oled.c:82: i2c_write(OLED_FONT[ptr_index]);
      001496 EE               [12] 5250 	mov	a,r6
      001497 24 C3            [12] 5251 	add	a, #_OLED_FONT
      001499 F5 82            [12] 5252 	mov	dpl,a
      00149B EF               [12] 5253 	mov	a,r7
      00149C 34 1F            [12] 5254 	addc	a, #(_OLED_FONT >> 8)
      00149E F5 83            [12] 5255 	mov	dph,a
      0014A0 E4               [12] 5256 	clr	a
      0014A1 93               [24] 5257 	movc	a,@a+dptr
      0014A2 F5 82            [12] 5258 	mov	dpl,a
      0014A4 C0 07            [24] 5259 	push	ar7
      0014A6 C0 06            [24] 5260 	push	ar6
      0014A8 C0 05            [24] 5261 	push	ar5
      0014AA 12 12 6E         [24] 5262 	lcall	_i2c_write
      0014AD D0 05            [24] 5263 	pop	ar5
      0014AF D0 06            [24] 5264 	pop	ar6
      0014B1 D0 07            [24] 5265 	pop	ar7
                                   5266 ;	../oled.c:83: ptr_index = ptr_index + 1;
      0014B3 8E 03            [24] 5267 	mov	ar3,r6
      0014B5 8F 04            [24] 5268 	mov	ar4,r7
      0014B7 0B               [12] 5269 	inc	r3
      0014B8 BB 00 01         [24] 5270 	cjne	r3,#0x00,00122$
      0014BB 0C               [12] 5271 	inc	r4
      0014BC                       5272 00122$:
      0014BC 8B 06            [24] 5273 	mov	ar6,r3
      0014BE 8C 07            [24] 5274 	mov	ar7,r4
                                   5275 ;	../oled.c:80: for (uint8_t i = 0; i < 5; i++)
      0014C0 0D               [12] 5276 	inc	r5
      0014C1 80 CE            [24] 5277 	sjmp	00103$
      0014C3                       5278 00101$:
                                   5279 ;	../oled.c:85: i2c_write(0x00); // 1 blank column between characters
      0014C3 75 82 00         [24] 5280 	mov	dpl, #0x00
      0014C6 12 12 6E         [24] 5281 	lcall	_i2c_write
                                   5282 ;	../oled.c:86: i2c_stop();
                                   5283 ;	../oled.c:87: }
      0014C9 02 12 31         [24] 5284 	ljmp	_i2c_stop
                                   5285 ;------------------------------------------------------------
                                   5286 ;Allocation info for local variables in function 'oled_put_str'
                                   5287 ;------------------------------------------------------------
                                   5288 ;len           Allocated with name '_oled_put_str_PARM_2'
                                   5289 ;input_str     Allocated to registers r5 r6 r7 
                                   5290 ;i             Allocated to registers r4 
                                   5291 ;------------------------------------------------------------
                                   5292 ;	../oled.c:89: void oled_put_str(uint8_t input_str[32], size_t len)
                                   5293 ;	-----------------------------------------
                                   5294 ;	 function oled_put_str
                                   5295 ;	-----------------------------------------
      0014CC                       5296 _oled_put_str:
      0014CC AD 82            [24] 5297 	mov	r5, dpl
      0014CE AE 83            [24] 5298 	mov	r6, dph
      0014D0 AF F0            [24] 5299 	mov	r7, b
                                   5300 ;	../oled.c:92: for (uint8_t i = 0; i < len; i++)
      0014D2 7C 00            [12] 5301 	mov	r4,#0x00
      0014D4                       5302 00105$:
      0014D4 8C 02            [24] 5303 	mov	ar2,r4
      0014D6 7B 00            [12] 5304 	mov	r3,#0x00
      0014D8 C3               [12] 5305 	clr	c
      0014D9 EA               [12] 5306 	mov	a,r2
      0014DA 95 2F            [12] 5307 	subb	a,_oled_put_str_PARM_2
      0014DC EB               [12] 5308 	mov	a,r3
      0014DD 95 30            [12] 5309 	subb	a,(_oled_put_str_PARM_2 + 1)
      0014DF 50 2E            [24] 5310 	jnc	00107$
                                   5311 ;	../oled.c:94: if (input_str[i] == '\n')
      0014E1 EC               [12] 5312 	mov	a,r4
      0014E2 2D               [12] 5313 	add	a, r5
      0014E3 F9               [12] 5314 	mov	r1,a
      0014E4 E4               [12] 5315 	clr	a
      0014E5 3E               [12] 5316 	addc	a, r6
      0014E6 FA               [12] 5317 	mov	r2,a
      0014E7 8F 03            [24] 5318 	mov	ar3,r7
      0014E9 89 82            [24] 5319 	mov	dpl,r1
      0014EB 8A 83            [24] 5320 	mov	dph,r2
      0014ED 8B F0            [24] 5321 	mov	b,r3
      0014EF 12 1F 83         [24] 5322 	lcall	__gptrget
      0014F2 FB               [12] 5323 	mov	r3,a
      0014F3 BB 0A 01         [24] 5324 	cjne	r3,#0x0a,00102$
                                   5325 ;	../oled.c:96: return;
      0014F6 22               [24] 5326 	ret
      0014F7                       5327 00102$:
                                   5328 ;	../oled.c:99: oled_putc(input_str[i]);
      0014F7 8B 82            [24] 5329 	mov	dpl, r3
      0014F9 C0 07            [24] 5330 	push	ar7
      0014FB C0 06            [24] 5331 	push	ar6
      0014FD C0 05            [24] 5332 	push	ar5
      0014FF C0 04            [24] 5333 	push	ar4
      001501 12 14 60         [24] 5334 	lcall	_oled_putc
      001504 D0 04            [24] 5335 	pop	ar4
      001506 D0 05            [24] 5336 	pop	ar5
      001508 D0 06            [24] 5337 	pop	ar6
      00150A D0 07            [24] 5338 	pop	ar7
                                   5339 ;	../oled.c:92: for (uint8_t i = 0; i < len; i++)
      00150C 0C               [12] 5340 	inc	r4
      00150D 80 C5            [24] 5341 	sjmp	00105$
      00150F                       5342 00107$:
                                   5343 ;	../oled.c:101: }
      00150F 22               [24] 5344 	ret
                                   5345 ;------------------------------------------------------------
                                   5346 ;Allocation info for local variables in function 'main'
                                   5347 ;------------------------------------------------------------
                                   5348 ;is_armed      Allocated with name '_main_is_armed_10001_211'
                                   5349 ;throttle      Allocated to registers r5 r6 
                                   5350 ;last_throttle Allocated with name '_main_last_throttle_10001_211'
                                   5351 ;millis_now    Allocated to registers r7 
                                   5352 ;millis_dshot_last Allocated with name '_main_millis_dshot_last_10001_211'
                                   5353 ;millis_oled_last Allocated with name '_main_millis_oled_last_10001_211'
                                   5354 ;millis_throttle_last Allocated with name '_main_millis_throttle_last_10001_211'
                                   5355 ;erpm          Allocated with name '_main_erpm_10001_211'
                                   5356 ;raw21         Allocated with name '_main_raw21_30002_216'
                                   5357 ;gcr20         Allocated to registers r2 r3 r4 r7 
                                   5358 ;------------------------------------------------------------
                                   5359 ;	../main.c:14: void main(void)
                                   5360 ;	-----------------------------------------
                                   5361 ;	 function main
                                   5362 ;	-----------------------------------------
      001510                       5363 _main:
                                   5364 ;	../main.c:17: SAFE_MODE = 0x55; // Enter SAFE_MODE step1
      001510 75 A1 55         [24] 5365 	mov	_SAFE_MODE,#0x55
                                   5366 ;	../main.c:18: SAFE_MODE = 0xAA; // step2
      001513 75 A1 AA         [24] 5367 	mov	_SAFE_MODE,#0xaa
                                   5368 ;	../main.c:20: CLOCK_CFG &= ~0x07; // Clear last 3 bits
      001516 53 B9 F8         [24] 5369 	anl	_CLOCK_CFG,#0xf8
                                   5370 ;	../main.c:21: CLOCK_CFG |= F_24M; // Write new value to aim for 24Mhz (you don't get exact 24Mhz using RC osc unless enabling usb stack which seems to synchronize the clock)
      001519 43 B9 06         [24] 5371 	orl	_CLOCK_CFG,#0x06
                                   5372 ;	../main.c:22: SAFE_MODE = 0XAA;   // terminate safe mode by writing any value */
      00151C 75 A1 AA         [24] 5373 	mov	_SAFE_MODE,#0xaa
                                   5374 ;	../main.c:25: P1_MOD_OC = 0xFF;
      00151F 75 92 FF         [24] 5375 	mov	_P1_MOD_OC,#0xff
                                   5376 ;	../main.c:26: P1_DIR_PU = 0xFF;
      001522 75 93 FF         [24] 5377 	mov	_P1_DIR_PU,#0xff
                                   5378 ;	../main.c:28: timer0_Init();
      001525 12 01 08         [24] 5379 	lcall	_timer0_Init
                                   5380 ;	../main.c:29: timer2_Init();
      001528 12 00 DC         [24] 5381 	lcall	_timer2_Init
                                   5382 ;	../main.c:31: IE |= ET0 | ET2; // enable Timer2 interrupt
      00152B 43 A8 22         [24] 5383 	orl	_IE,#0x22
                                   5384 ;	../main.c:32: EA = 1;          // enable global interrupt
                                   5385 ;	assignBit
      00152E D2 AF            [12] 5386 	setb	_EA
                                   5387 ;	../main.c:34: uint8_t is_armed = 0;
      001530 75 31 00         [24] 5388 	mov	_main_is_armed_10001_211,#0x00
                                   5389 ;	../main.c:37: uint16_t throttle = 250;
      001533 7D FA            [12] 5390 	mov	r5,#0xfa
                                   5391 ;	../main.c:38: uint16_t last_throttle = 0;
      001535 E4               [12] 5392 	clr	a
      001536 FE               [12] 5393 	mov	r6,a
      001537 F5 32            [12] 5394 	mov	_main_last_throttle_10001_211,a
      001539 F5 33            [12] 5395 	mov	(_main_last_throttle_10001_211 + 1),a
                                   5396 ;	../main.c:41: uint8_t millis_dshot_last = 0;
      00153B F5 34            [12] 5397 	mov	_main_millis_dshot_last_10001_211,a
                                   5398 ;	../main.c:42: uint8_t millis_oled_last = 0;
      00153D F5 35            [12] 5399 	mov	_main_millis_oled_last_10001_211,a
                                   5400 ;	../main.c:43: uint8_t millis_throttle_last = 0;
      00153F F5 36            [12] 5401 	mov	_main_millis_throttle_last_10001_211,a
                                   5402 ;	../main.c:45: uint32_t erpm = 0;
      001541 F5 37            [12] 5403 	mov	_main_erpm_10001_211,a
      001543 F5 38            [12] 5404 	mov	(_main_erpm_10001_211 + 1),a
      001545 F5 39            [12] 5405 	mov	(_main_erpm_10001_211 + 2),a
      001547 F5 3A            [12] 5406 	mov	(_main_erpm_10001_211 + 3),a
                                   5407 ;	../main.c:47: oled_init(); // Initialize OLED display
      001549 C0 06            [24] 5408 	push	ar6
      00154B C0 05            [24] 5409 	push	ar5
      00154D 12 13 52         [24] 5410 	lcall	_oled_init
      001550 D0 05            [24] 5411 	pop	ar5
      001552 D0 06            [24] 5412 	pop	ar6
                                   5413 ;	../main.c:50: while (!is_armed) // send 0 for 300ms
      001554                       5414 00101$:
      001554 E5 31            [12] 5415 	mov	a,_main_is_armed_10001_211
      001556 70 10            [24] 5416 	jnz	00117$
                                   5417 ;	../main.c:52: is_armed = dshot_arm_nonblocking();
      001558 C0 06            [24] 5418 	push	ar6
      00155A C0 05            [24] 5419 	push	ar5
      00155C 12 11 BC         [24] 5420 	lcall	_dshot_arm_nonblocking
      00155F 85 82 31         [24] 5421 	mov	_main_is_armed_10001_211,dpl
      001562 D0 05            [24] 5422 	pop	ar5
      001564 D0 06            [24] 5423 	pop	ar6
                                   5424 ;	../main.c:55: while (1)
      001566 80 EC            [24] 5425 	sjmp	00101$
      001568                       5426 00117$:
                                   5427 ;	../main.c:58: millis_now = millis_tick - millis_dshot_last;
      001568 E5 22            [12] 5428 	mov	a,_millis_tick
      00156A C3               [12] 5429 	clr	c
      00156B 95 34            [12] 5430 	subb	a,_main_millis_dshot_last_10001_211
      00156D F8               [12] 5431 	mov	r0,a
                                   5432 ;	../main.c:60: if (is_armed && millis_now >= 5) // update every 5ms (200hz)
      00156E E5 31            [12] 5433 	mov	a,_main_is_armed_10001_211
      001570 70 03            [24] 5434 	jnz	00185$
      001572 02 15 FD         [24] 5435 	ljmp	00107$
      001575                       5436 00185$:
      001575 B8 05 00         [24] 5437 	cjne	r0,#0x05,00186$
      001578                       5438 00186$:
      001578 50 03            [24] 5439 	jnc	00187$
      00157A 02 15 FD         [24] 5440 	ljmp	00107$
      00157D                       5441 00187$:
                                   5442 ;	../main.c:62: millis_dshot_last = millis_tick;
      00157D 85 22 34         [24] 5443 	mov	_main_millis_dshot_last_10001_211,_millis_tick
                                   5444 ;	../main.c:64: if (throttle != last_throttle)
      001580 ED               [12] 5445 	mov	a,r5
      001581 B5 32 06         [24] 5446 	cjne	a,_main_last_throttle_10001_211,00188$
      001584 EE               [12] 5447 	mov	a,r6
      001585 B5 33 02         [24] 5448 	cjne	a,(_main_last_throttle_10001_211 + 1),00188$
      001588 80 1C            [24] 5449 	sjmp	00105$
      00158A                       5450 00188$:
                                   5451 ;	../main.c:67: frame = crc_calc(throttle, TL_BIT); // calculate CRC and append to new frame
      00158A 75 10 00         [24] 5452 	mov	_crc_calc_PARM_2,#0x00
      00158D 8D 82            [24] 5453 	mov	dpl, r5
      00158F 8E 83            [24] 5454 	mov	dph, r6
      001591 C0 06            [24] 5455 	push	ar6
      001593 C0 05            [24] 5456 	push	ar5
      001595 12 02 77         [24] 5457 	lcall	_crc_calc
      001598 85 82 23         [24] 5458 	mov	_frame,dpl
      00159B 85 83 24         [24] 5459 	mov	(_frame + 1),dph
      00159E D0 05            [24] 5460 	pop	ar5
      0015A0 D0 06            [24] 5461 	pop	ar6
                                   5462 ;	../main.c:68: last_throttle = throttle;
      0015A2 8D 32            [24] 5463 	mov	_main_last_throttle_10001_211,r5
      0015A4 8E 33            [24] 5464 	mov	(_main_last_throttle_10001_211 + 1),r6
      0015A6                       5465 00105$:
                                   5466 ;	../main.c:71: send_dshot_frame(frame);
      0015A6 85 23 82         [24] 5467 	mov	dpl, _frame
      0015A9 85 24 83         [24] 5468 	mov	dph, (_frame + 1)
      0015AC C0 06            [24] 5469 	push	ar6
      0015AE C0 05            [24] 5470 	push	ar5
      0015B0 12 02 E2         [24] 5471 	lcall	_send_dshot_frame
                                   5472 ;	../main.c:74: uint32_t raw21 = dshot_tel_read_raw21();
      0015B3 12 0B 5B         [24] 5473 	lcall	_dshot_tel_read_raw21
      0015B6 85 82 3B         [24] 5474 	mov	_main_raw21_30002_216,dpl
      0015B9 85 83 3C         [24] 5475 	mov	(_main_raw21_30002_216 + 1),dph
      0015BC 85 F0 3D         [24] 5476 	mov	(_main_raw21_30002_216 + 2),b
                                   5477 ;	../main.c:75: uint32_t gcr20 = (raw21 ^ (raw21 >> 1)) & 0x0FFFFFUL;
      0015BF F5 3E            [12] 5478 	mov	(_main_raw21_30002_216 + 3),a
      0015C1 C3               [12] 5479 	clr	c
      0015C2 13               [12] 5480 	rrc	a
      0015C3 FF               [12] 5481 	mov	r7,a
      0015C4 E5 3D            [12] 5482 	mov	a,(_main_raw21_30002_216 + 2)
      0015C6 13               [12] 5483 	rrc	a
      0015C7 FC               [12] 5484 	mov	r4,a
      0015C8 E5 3C            [12] 5485 	mov	a,(_main_raw21_30002_216 + 1)
      0015CA 13               [12] 5486 	rrc	a
      0015CB FB               [12] 5487 	mov	r3,a
      0015CC E5 3B            [12] 5488 	mov	a,_main_raw21_30002_216
      0015CE 13               [12] 5489 	rrc	a
      0015CF FA               [12] 5490 	mov	r2,a
      0015D0 E5 3B            [12] 5491 	mov	a,_main_raw21_30002_216
      0015D2 62 02            [12] 5492 	xrl	ar2,a
      0015D4 E5 3C            [12] 5493 	mov	a,(_main_raw21_30002_216 + 1)
      0015D6 62 03            [12] 5494 	xrl	ar3,a
      0015D8 E5 3D            [12] 5495 	mov	a,(_main_raw21_30002_216 + 2)
      0015DA 62 04            [12] 5496 	xrl	ar4,a
      0015DC E5 3E            [12] 5497 	mov	a,(_main_raw21_30002_216 + 3)
      0015DE 62 07            [12] 5498 	xrl	ar7,a
      0015E0 53 04 0F         [24] 5499 	anl	ar4,#0x0f
      0015E3 7F 00            [12] 5500 	mov	r7,#0x00
                                   5501 ;	../main.c:76: dshot_tel_decode_erpm(gcr20, &erpm);
      0015E5 75 25 37         [24] 5502 	mov	_dshot_tel_decode_erpm_PARM_2,#_main_erpm_10001_211
      0015E8 8F 26            [24] 5503 	mov	(_dshot_tel_decode_erpm_PARM_2 + 1),r7
      0015EA 75 27 40         [24] 5504 	mov	(_dshot_tel_decode_erpm_PARM_2 + 2),#0x40
      0015ED 8A 82            [24] 5505 	mov	dpl, r2
      0015EF 8B 83            [24] 5506 	mov	dph, r3
      0015F1 8C F0            [24] 5507 	mov	b, r4
      0015F3 EF               [12] 5508 	mov	a, r7
      0015F4 12 01 15         [24] 5509 	lcall	_dshot_tel_decode_erpm
      0015F7 D0 05            [24] 5510 	pop	ar5
      0015F9 D0 06            [24] 5511 	pop	ar6
      0015FB 80 14            [24] 5512 	sjmp	00108$
      0015FD                       5513 00107$:
                                   5514 ;	../main.c:80: send_dshot_frame(crc_calc(0, 0)); // arm/disarm
      0015FD 75 10 00         [24] 5515 	mov	_crc_calc_PARM_2,#0x00
      001600 90 00 00         [24] 5516 	mov	dptr,#0x0000
      001603 C0 06            [24] 5517 	push	ar6
      001605 C0 05            [24] 5518 	push	ar5
      001607 12 02 77         [24] 5519 	lcall	_crc_calc
      00160A 12 02 E2         [24] 5520 	lcall	_send_dshot_frame
      00160D D0 05            [24] 5521 	pop	ar5
      00160F D0 06            [24] 5522 	pop	ar6
      001611                       5523 00108$:
                                   5524 ;	../main.c:82: millis_now = millis_tick - millis_throttle_last;
      001611 E5 22            [12] 5525 	mov	a,_millis_tick
      001613 C3               [12] 5526 	clr	c
      001614 95 36            [12] 5527 	subb	a,_main_millis_throttle_last_10001_211
      001616 FF               [12] 5528 	mov	r7,a
                                   5529 ;	../main.c:84: if (millis_now >= 10) // update every 10ms
      001617 BF 0A 00         [24] 5530 	cjne	r7,#0x0a,00189$
      00161A                       5531 00189$:
      00161A 40 16            [24] 5532 	jc	00113$
                                   5533 ;	../main.c:86: millis_throttle_last = millis_tick;
      00161C 85 22 36         [24] 5534 	mov	_main_millis_throttle_last_10001_211,_millis_tick
                                   5535 ;	../main.c:87: throttle++;
      00161F 0D               [12] 5536 	inc	r5
      001620 BD 00 01         [24] 5537 	cjne	r5,#0x00,00191$
      001623 0E               [12] 5538 	inc	r6
      001624                       5539 00191$:
                                   5540 ;	../main.c:88: if (throttle == 2048)
      001624 8D 04            [24] 5541 	mov	ar4,r5
      001626 8E 07            [24] 5542 	mov	ar7,r6
      001628 BC 00 07         [24] 5543 	cjne	r4,#0x00,00113$
      00162B BF 08 04         [24] 5544 	cjne	r7,#0x08,00113$
                                   5545 ;	../main.c:90: throttle = 48; // reset
      00162E 7D 30            [12] 5546 	mov	r5,#0x30
      001630 7E 00            [12] 5547 	mov	r6,#0x00
      001632                       5548 00113$:
                                   5549 ;	../main.c:94: millis_now = millis_tick - millis_oled_last;
      001632 E5 22            [12] 5550 	mov	a,_millis_tick
      001634 C3               [12] 5551 	clr	c
      001635 95 35            [12] 5552 	subb	a,_main_millis_oled_last_10001_211
      001637 FF               [12] 5553 	mov	r7,a
                                   5554 ;	../main.c:95: if (millis_now >= 255)
      001638 BF FF 00         [24] 5555 	cjne	r7,#0xff,00194$
      00163B                       5556 00194$:
      00163B 50 03            [24] 5557 	jnc	00195$
      00163D 02 15 68         [24] 5558 	ljmp	00117$
      001640                       5559 00195$:
                                   5560 ;	../main.c:97: millis_oled_last = millis_tick;
      001640 85 22 35         [24] 5561 	mov	_main_millis_oled_last_10001_211,_millis_tick
                                   5562 ;	../main.c:98: sprintf(buf, "RPM = %lu \n", erpm / MOTOR_POLE_PAIRS);
      001643 E5 3A            [12] 5563 	mov	a,(_main_erpm_10001_211 + 3)
      001645 C3               [12] 5564 	clr	c
      001646 13               [12] 5565 	rrc	a
      001647 FF               [12] 5566 	mov	r7,a
      001648 E5 39            [12] 5567 	mov	a,(_main_erpm_10001_211 + 2)
      00164A 13               [12] 5568 	rrc	a
      00164B FC               [12] 5569 	mov	r4,a
      00164C E5 38            [12] 5570 	mov	a,(_main_erpm_10001_211 + 1)
      00164E 13               [12] 5571 	rrc	a
      00164F FB               [12] 5572 	mov	r3,a
      001650 E5 37            [12] 5573 	mov	a,_main_erpm_10001_211
      001652 13               [12] 5574 	rrc	a
      001653 FA               [12] 5575 	mov	r2,a
      001654 C0 06            [24] 5576 	push	ar6
      001656 C0 05            [24] 5577 	push	ar5
      001658 C0 02            [24] 5578 	push	ar2
      00165A C0 03            [24] 5579 	push	ar3
      00165C C0 04            [24] 5580 	push	ar4
      00165E C0 07            [24] 5581 	push	ar7
      001660 74 A3            [12] 5582 	mov	a,#___str_0
      001662 C0 E0            [24] 5583 	push	acc
      001664 74 21            [12] 5584 	mov	a,#(___str_0 >> 8)
      001666 C0 E0            [24] 5585 	push	acc
      001668 74 80            [12] 5586 	mov	a,#0x80
      00166A C0 E0            [24] 5587 	push	acc
      00166C 74 01            [12] 5588 	mov	a,#_buf
      00166E C0 E0            [24] 5589 	push	acc
      001670 74 00            [12] 5590 	mov	a,#(_buf >> 8)
      001672 C0 E0            [24] 5591 	push	acc
      001674 E4               [12] 5592 	clr	a
      001675 C0 E0            [24] 5593 	push	acc
      001677 12 17 F5         [24] 5594 	lcall	_sprintf
      00167A E5 81            [12] 5595 	mov	a,sp
      00167C 24 F6            [12] 5596 	add	a,#0xf6
      00167E F5 81            [12] 5597 	mov	sp,a
                                   5598 ;	../main.c:100: oled_clear();
      001680 12 14 23         [24] 5599 	lcall	_oled_clear
                                   5600 ;	../main.c:101: oled_set_cursor(0, 0);
      001683 75 2E 00         [24] 5601 	mov	_oled_set_cursor_PARM_2,#0x00
      001686 75 82 00         [24] 5602 	mov	dpl, #0x00
      001689 12 13 E8         [24] 5603 	lcall	_oled_set_cursor
                                   5604 ;	../main.c:102: oled_put_str((uint8_t *)buf, strlen(buf));
      00168C 90 00 01         [24] 5605 	mov	dptr,#_buf
      00168F 75 F0 00         [24] 5606 	mov	b, #0x00
      001692 12 1F 6B         [24] 5607 	lcall	_strlen
      001695 85 82 2F         [24] 5608 	mov	_oled_put_str_PARM_2,dpl
      001698 85 83 30         [24] 5609 	mov	(_oled_put_str_PARM_2 + 1),dph
      00169B 90 00 01         [24] 5610 	mov	dptr,#_buf
      00169E 75 F0 00         [24] 5611 	mov	b, #0x00
      0016A1 12 14 CC         [24] 5612 	lcall	_oled_put_str
      0016A4 D0 05            [24] 5613 	pop	ar5
      0016A6 D0 06            [24] 5614 	pop	ar6
                                   5615 ;	../main.c:105: }
      0016A8 02 15 68         [24] 5616 	ljmp	00117$
                                   5617 	.area CSEG    (CODE)
                                   5618 	.area CONST   (CODE)
                                   5619 	.area CONST   (CODE)
      001FA3                       5620 _gcr_decode_table:
      001FA3 FF                    5621 	.db #0xff	; 255
      001FA4 FF                    5622 	.db #0xff	; 255
      001FA5 FF                    5623 	.db #0xff	; 255
      001FA6 FF                    5624 	.db #0xff	; 255
      001FA7 FF                    5625 	.db #0xff	; 255
      001FA8 FF                    5626 	.db #0xff	; 255
      001FA9 FF                    5627 	.db #0xff	; 255
      001FAA FF                    5628 	.db #0xff	; 255
      001FAB FF                    5629 	.db #0xff	; 255
      001FAC 09                    5630 	.db #0x09	; 9
      001FAD 0A                    5631 	.db #0x0a	; 10
      001FAE 0B                    5632 	.db #0x0b	; 11
      001FAF FF                    5633 	.db #0xff	; 255
      001FB0 0D                    5634 	.db #0x0d	; 13
      001FB1 0E                    5635 	.db #0x0e	; 14
      001FB2 0F                    5636 	.db #0x0f	; 15
      001FB3 FF                    5637 	.db #0xff	; 255
      001FB4 FF                    5638 	.db #0xff	; 255
      001FB5 02                    5639 	.db #0x02	; 2
      001FB6 03                    5640 	.db #0x03	; 3
      001FB7 FF                    5641 	.db #0xff	; 255
      001FB8 05                    5642 	.db #0x05	; 5
      001FB9 06                    5643 	.db #0x06	; 6
      001FBA 07                    5644 	.db #0x07	; 7
      001FBB FF                    5645 	.db #0xff	; 255
      001FBC 00                    5646 	.db #0x00	; 0
      001FBD 08                    5647 	.db #0x08	; 8
      001FBE 01                    5648 	.db #0x01	; 1
      001FBF FF                    5649 	.db #0xff	; 255
      001FC0 04                    5650 	.db #0x04	; 4
      001FC1 0C                    5651 	.db #0x0c	; 12
      001FC2 FF                    5652 	.db #0xff	; 255
                                   5653 	.area CSEG    (CODE)
                                   5654 	.area CONST   (CODE)
      001FC3                       5655 _OLED_FONT:
      001FC3 00                    5656 	.db #0x00	; 0
      001FC4 00                    5657 	.db #0x00	; 0
      001FC5 00                    5658 	.db #0x00	; 0
      001FC6 00                    5659 	.db #0x00	; 0
      001FC7 00                    5660 	.db #0x00	; 0
      001FC8 00                    5661 	.db #0x00	; 0
      001FC9 00                    5662 	.db #0x00	; 0
      001FCA 5F                    5663 	.db #0x5f	; 95
      001FCB 00                    5664 	.db #0x00	; 0
      001FCC 00                    5665 	.db #0x00	; 0
      001FCD 00                    5666 	.db #0x00	; 0
      001FCE 07                    5667 	.db #0x07	; 7
      001FCF 00                    5668 	.db #0x00	; 0
      001FD0 07                    5669 	.db #0x07	; 7
      001FD1 00                    5670 	.db #0x00	; 0
      001FD2 14                    5671 	.db #0x14	; 20
      001FD3 7F                    5672 	.db #0x7f	; 127
      001FD4 14                    5673 	.db #0x14	; 20
      001FD5 7F                    5674 	.db #0x7f	; 127
      001FD6 14                    5675 	.db #0x14	; 20
      001FD7 24                    5676 	.db #0x24	; 36
      001FD8 2A                    5677 	.db #0x2a	; 42
      001FD9 7F                    5678 	.db #0x7f	; 127
      001FDA 2A                    5679 	.db #0x2a	; 42
      001FDB 12                    5680 	.db #0x12	; 18
      001FDC 23                    5681 	.db #0x23	; 35
      001FDD 13                    5682 	.db #0x13	; 19
      001FDE 08                    5683 	.db #0x08	; 8
      001FDF 64                    5684 	.db #0x64	; 100	'd'
      001FE0 62                    5685 	.db #0x62	; 98	'b'
      001FE1 36                    5686 	.db #0x36	; 54	'6'
      001FE2 49                    5687 	.db #0x49	; 73	'I'
      001FE3 55                    5688 	.db #0x55	; 85	'U'
      001FE4 22                    5689 	.db #0x22	; 34
      001FE5 50                    5690 	.db #0x50	; 80	'P'
      001FE6 00                    5691 	.db #0x00	; 0
      001FE7 04                    5692 	.db #0x04	; 4
      001FE8 03                    5693 	.db #0x03	; 3
      001FE9 00                    5694 	.db #0x00	; 0
      001FEA 00                    5695 	.db #0x00	; 0
      001FEB 00                    5696 	.db #0x00	; 0
      001FEC 1C                    5697 	.db #0x1c	; 28
      001FED 22                    5698 	.db #0x22	; 34
      001FEE 41                    5699 	.db #0x41	; 65	'A'
      001FEF 00                    5700 	.db #0x00	; 0
      001FF0 00                    5701 	.db #0x00	; 0
      001FF1 41                    5702 	.db #0x41	; 65	'A'
      001FF2 22                    5703 	.db #0x22	; 34
      001FF3 1C                    5704 	.db #0x1c	; 28
      001FF4 00                    5705 	.db #0x00	; 0
      001FF5 14                    5706 	.db #0x14	; 20
      001FF6 08                    5707 	.db #0x08	; 8
      001FF7 3E                    5708 	.db #0x3e	; 62
      001FF8 08                    5709 	.db #0x08	; 8
      001FF9 14                    5710 	.db #0x14	; 20
      001FFA 08                    5711 	.db #0x08	; 8
      001FFB 08                    5712 	.db #0x08	; 8
      001FFC 3E                    5713 	.db #0x3e	; 62
      001FFD 08                    5714 	.db #0x08	; 8
      001FFE 08                    5715 	.db #0x08	; 8
      001FFF 00                    5716 	.db #0x00	; 0
      002000 80                    5717 	.db #0x80	; 128
      002001 60                    5718 	.db #0x60	; 96
      002002 00                    5719 	.db #0x00	; 0
      002003 00                    5720 	.db #0x00	; 0
      002004 08                    5721 	.db #0x08	; 8
      002005 08                    5722 	.db #0x08	; 8
      002006 08                    5723 	.db #0x08	; 8
      002007 08                    5724 	.db #0x08	; 8
      002008 08                    5725 	.db #0x08	; 8
      002009 00                    5726 	.db #0x00	; 0
      00200A 60                    5727 	.db #0x60	; 96
      00200B 60                    5728 	.db #0x60	; 96
      00200C 00                    5729 	.db #0x00	; 0
      00200D 00                    5730 	.db #0x00	; 0
      00200E 20                    5731 	.db #0x20	; 32
      00200F 10                    5732 	.db #0x10	; 16
      002010 08                    5733 	.db #0x08	; 8
      002011 04                    5734 	.db #0x04	; 4
      002012 02                    5735 	.db #0x02	; 2
      002013 3E                    5736 	.db #0x3e	; 62
      002014 51                    5737 	.db #0x51	; 81	'Q'
      002015 49                    5738 	.db #0x49	; 73	'I'
      002016 45                    5739 	.db #0x45	; 69	'E'
      002017 3E                    5740 	.db #0x3e	; 62
      002018 44                    5741 	.db #0x44	; 68	'D'
      002019 42                    5742 	.db #0x42	; 66	'B'
      00201A 7F                    5743 	.db #0x7f	; 127
      00201B 40                    5744 	.db #0x40	; 64
      00201C 40                    5745 	.db #0x40	; 64
      00201D 42                    5746 	.db #0x42	; 66	'B'
      00201E 61                    5747 	.db #0x61	; 97	'a'
      00201F 51                    5748 	.db #0x51	; 81	'Q'
      002020 49                    5749 	.db #0x49	; 73	'I'
      002021 46                    5750 	.db #0x46	; 70	'F'
      002022 22                    5751 	.db #0x22	; 34
      002023 41                    5752 	.db #0x41	; 65	'A'
      002024 49                    5753 	.db #0x49	; 73	'I'
      002025 49                    5754 	.db #0x49	; 73	'I'
      002026 36                    5755 	.db #0x36	; 54	'6'
      002027 18                    5756 	.db #0x18	; 24
      002028 14                    5757 	.db #0x14	; 20
      002029 12                    5758 	.db #0x12	; 18
      00202A 7F                    5759 	.db #0x7f	; 127
      00202B 10                    5760 	.db #0x10	; 16
      00202C 2F                    5761 	.db #0x2f	; 47
      00202D 49                    5762 	.db #0x49	; 73	'I'
      00202E 49                    5763 	.db #0x49	; 73	'I'
      00202F 49                    5764 	.db #0x49	; 73	'I'
      002030 31                    5765 	.db #0x31	; 49	'1'
      002031 3E                    5766 	.db #0x3e	; 62
      002032 49                    5767 	.db #0x49	; 73	'I'
      002033 49                    5768 	.db #0x49	; 73	'I'
      002034 49                    5769 	.db #0x49	; 73	'I'
      002035 32                    5770 	.db #0x32	; 50	'2'
      002036 03                    5771 	.db #0x03	; 3
      002037 01                    5772 	.db #0x01	; 1
      002038 71                    5773 	.db #0x71	; 113	'q'
      002039 09                    5774 	.db #0x09	; 9
      00203A 07                    5775 	.db #0x07	; 7
      00203B 36                    5776 	.db #0x36	; 54	'6'
      00203C 49                    5777 	.db #0x49	; 73	'I'
      00203D 49                    5778 	.db #0x49	; 73	'I'
      00203E 49                    5779 	.db #0x49	; 73	'I'
      00203F 36                    5780 	.db #0x36	; 54	'6'
      002040 26                    5781 	.db #0x26	; 38
      002041 49                    5782 	.db #0x49	; 73	'I'
      002042 49                    5783 	.db #0x49	; 73	'I'
      002043 49                    5784 	.db #0x49	; 73	'I'
      002044 3E                    5785 	.db #0x3e	; 62
      002045 00                    5786 	.db #0x00	; 0
      002046 36                    5787 	.db #0x36	; 54	'6'
      002047 36                    5788 	.db #0x36	; 54	'6'
      002048 00                    5789 	.db #0x00	; 0
      002049 00                    5790 	.db #0x00	; 0
      00204A 00                    5791 	.db #0x00	; 0
      00204B 80                    5792 	.db #0x80	; 128
      00204C 68                    5793 	.db #0x68	; 104	'h'
      00204D 00                    5794 	.db #0x00	; 0
      00204E 00                    5795 	.db #0x00	; 0
      00204F 00                    5796 	.db #0x00	; 0
      002050 08                    5797 	.db #0x08	; 8
      002051 14                    5798 	.db #0x14	; 20
      002052 22                    5799 	.db #0x22	; 34
      002053 00                    5800 	.db #0x00	; 0
      002054 14                    5801 	.db #0x14	; 20
      002055 14                    5802 	.db #0x14	; 20
      002056 14                    5803 	.db #0x14	; 20
      002057 14                    5804 	.db #0x14	; 20
      002058 14                    5805 	.db #0x14	; 20
      002059 00                    5806 	.db #0x00	; 0
      00205A 22                    5807 	.db #0x22	; 34
      00205B 14                    5808 	.db #0x14	; 20
      00205C 08                    5809 	.db #0x08	; 8
      00205D 00                    5810 	.db #0x00	; 0
      00205E 02                    5811 	.db #0x02	; 2
      00205F 01                    5812 	.db #0x01	; 1
      002060 51                    5813 	.db #0x51	; 81	'Q'
      002061 09                    5814 	.db #0x09	; 9
      002062 06                    5815 	.db #0x06	; 6
      002063 3E                    5816 	.db #0x3e	; 62
      002064 41                    5817 	.db #0x41	; 65	'A'
      002065 5D                    5818 	.db #0x5d	; 93
      002066 55                    5819 	.db #0x55	; 85	'U'
      002067 5E                    5820 	.db #0x5e	; 94
      002068 7C                    5821 	.db #0x7c	; 124
      002069 12                    5822 	.db #0x12	; 18
      00206A 11                    5823 	.db #0x11	; 17
      00206B 12                    5824 	.db #0x12	; 18
      00206C 7C                    5825 	.db #0x7c	; 124
      00206D 7F                    5826 	.db #0x7f	; 127
      00206E 49                    5827 	.db #0x49	; 73	'I'
      00206F 49                    5828 	.db #0x49	; 73	'I'
      002070 49                    5829 	.db #0x49	; 73	'I'
      002071 36                    5830 	.db #0x36	; 54	'6'
      002072 3E                    5831 	.db #0x3e	; 62
      002073 41                    5832 	.db #0x41	; 65	'A'
      002074 41                    5833 	.db #0x41	; 65	'A'
      002075 41                    5834 	.db #0x41	; 65	'A'
      002076 22                    5835 	.db #0x22	; 34
      002077 7F                    5836 	.db #0x7f	; 127
      002078 41                    5837 	.db #0x41	; 65	'A'
      002079 41                    5838 	.db #0x41	; 65	'A'
      00207A 22                    5839 	.db #0x22	; 34
      00207B 1C                    5840 	.db #0x1c	; 28
      00207C 7F                    5841 	.db #0x7f	; 127
      00207D 49                    5842 	.db #0x49	; 73	'I'
      00207E 49                    5843 	.db #0x49	; 73	'I'
      00207F 49                    5844 	.db #0x49	; 73	'I'
      002080 41                    5845 	.db #0x41	; 65	'A'
      002081 7F                    5846 	.db #0x7f	; 127
      002082 09                    5847 	.db #0x09	; 9
      002083 09                    5848 	.db #0x09	; 9
      002084 09                    5849 	.db #0x09	; 9
      002085 01                    5850 	.db #0x01	; 1
      002086 3E                    5851 	.db #0x3e	; 62
      002087 41                    5852 	.db #0x41	; 65	'A'
      002088 49                    5853 	.db #0x49	; 73	'I'
      002089 49                    5854 	.db #0x49	; 73	'I'
      00208A 3A                    5855 	.db #0x3a	; 58
      00208B 7F                    5856 	.db #0x7f	; 127
      00208C 08                    5857 	.db #0x08	; 8
      00208D 08                    5858 	.db #0x08	; 8
      00208E 08                    5859 	.db #0x08	; 8
      00208F 7F                    5860 	.db #0x7f	; 127
      002090 41                    5861 	.db #0x41	; 65	'A'
      002091 41                    5862 	.db #0x41	; 65	'A'
      002092 7F                    5863 	.db #0x7f	; 127
      002093 41                    5864 	.db #0x41	; 65	'A'
      002094 41                    5865 	.db #0x41	; 65	'A'
      002095 20                    5866 	.db #0x20	; 32
      002096 40                    5867 	.db #0x40	; 64
      002097 41                    5868 	.db #0x41	; 65	'A'
      002098 3F                    5869 	.db #0x3f	; 63
      002099 01                    5870 	.db #0x01	; 1
      00209A 7F                    5871 	.db #0x7f	; 127
      00209B 08                    5872 	.db #0x08	; 8
      00209C 14                    5873 	.db #0x14	; 20
      00209D 22                    5874 	.db #0x22	; 34
      00209E 41                    5875 	.db #0x41	; 65	'A'
      00209F 7F                    5876 	.db #0x7f	; 127
      0020A0 40                    5877 	.db #0x40	; 64
      0020A1 40                    5878 	.db #0x40	; 64
      0020A2 40                    5879 	.db #0x40	; 64
      0020A3 40                    5880 	.db #0x40	; 64
      0020A4 7F                    5881 	.db #0x7f	; 127
      0020A5 02                    5882 	.db #0x02	; 2
      0020A6 0C                    5883 	.db #0x0c	; 12
      0020A7 02                    5884 	.db #0x02	; 2
      0020A8 7F                    5885 	.db #0x7f	; 127
      0020A9 7F                    5886 	.db #0x7f	; 127
      0020AA 04                    5887 	.db #0x04	; 4
      0020AB 08                    5888 	.db #0x08	; 8
      0020AC 10                    5889 	.db #0x10	; 16
      0020AD 7F                    5890 	.db #0x7f	; 127
      0020AE 3E                    5891 	.db #0x3e	; 62
      0020AF 41                    5892 	.db #0x41	; 65	'A'
      0020B0 41                    5893 	.db #0x41	; 65	'A'
      0020B1 41                    5894 	.db #0x41	; 65	'A'
      0020B2 3E                    5895 	.db #0x3e	; 62
      0020B3 7F                    5896 	.db #0x7f	; 127
      0020B4 09                    5897 	.db #0x09	; 9
      0020B5 09                    5898 	.db #0x09	; 9
      0020B6 09                    5899 	.db #0x09	; 9
      0020B7 06                    5900 	.db #0x06	; 6
      0020B8 3E                    5901 	.db #0x3e	; 62
      0020B9 41                    5902 	.db #0x41	; 65	'A'
      0020BA 41                    5903 	.db #0x41	; 65	'A'
      0020BB C1                    5904 	.db #0xc1	; 193
      0020BC BE                    5905 	.db #0xbe	; 190
      0020BD 7F                    5906 	.db #0x7f	; 127
      0020BE 09                    5907 	.db #0x09	; 9
      0020BF 19                    5908 	.db #0x19	; 25
      0020C0 29                    5909 	.db #0x29	; 41
      0020C1 46                    5910 	.db #0x46	; 70	'F'
      0020C2 26                    5911 	.db #0x26	; 38
      0020C3 49                    5912 	.db #0x49	; 73	'I'
      0020C4 49                    5913 	.db #0x49	; 73	'I'
      0020C5 49                    5914 	.db #0x49	; 73	'I'
      0020C6 32                    5915 	.db #0x32	; 50	'2'
      0020C7 01                    5916 	.db #0x01	; 1
      0020C8 01                    5917 	.db #0x01	; 1
      0020C9 7F                    5918 	.db #0x7f	; 127
      0020CA 01                    5919 	.db #0x01	; 1
      0020CB 01                    5920 	.db #0x01	; 1
      0020CC 3F                    5921 	.db #0x3f	; 63
      0020CD 40                    5922 	.db #0x40	; 64
      0020CE 40                    5923 	.db #0x40	; 64
      0020CF 40                    5924 	.db #0x40	; 64
      0020D0 3F                    5925 	.db #0x3f	; 63
      0020D1 1F                    5926 	.db #0x1f	; 31
      0020D2 20                    5927 	.db #0x20	; 32
      0020D3 40                    5928 	.db #0x40	; 64
      0020D4 20                    5929 	.db #0x20	; 32
      0020D5 1F                    5930 	.db #0x1f	; 31
      0020D6 3F                    5931 	.db #0x3f	; 63
      0020D7 40                    5932 	.db #0x40	; 64
      0020D8 38                    5933 	.db #0x38	; 56	'8'
      0020D9 40                    5934 	.db #0x40	; 64
      0020DA 3F                    5935 	.db #0x3f	; 63
      0020DB 63                    5936 	.db #0x63	; 99	'c'
      0020DC 14                    5937 	.db #0x14	; 20
      0020DD 08                    5938 	.db #0x08	; 8
      0020DE 14                    5939 	.db #0x14	; 20
      0020DF 63                    5940 	.db #0x63	; 99	'c'
      0020E0 07                    5941 	.db #0x07	; 7
      0020E1 08                    5942 	.db #0x08	; 8
      0020E2 70                    5943 	.db #0x70	; 112	'p'
      0020E3 08                    5944 	.db #0x08	; 8
      0020E4 07                    5945 	.db #0x07	; 7
      0020E5 61                    5946 	.db #0x61	; 97	'a'
      0020E6 51                    5947 	.db #0x51	; 81	'Q'
      0020E7 49                    5948 	.db #0x49	; 73	'I'
      0020E8 45                    5949 	.db #0x45	; 69	'E'
      0020E9 43                    5950 	.db #0x43	; 67	'C'
      0020EA 00                    5951 	.db #0x00	; 0
      0020EB 7F                    5952 	.db #0x7f	; 127
      0020EC 41                    5953 	.db #0x41	; 65	'A'
      0020ED 41                    5954 	.db #0x41	; 65	'A'
      0020EE 00                    5955 	.db #0x00	; 0
      0020EF 02                    5956 	.db #0x02	; 2
      0020F0 04                    5957 	.db #0x04	; 4
      0020F1 08                    5958 	.db #0x08	; 8
      0020F2 10                    5959 	.db #0x10	; 16
      0020F3 20                    5960 	.db #0x20	; 32
      0020F4 00                    5961 	.db #0x00	; 0
      0020F5 41                    5962 	.db #0x41	; 65	'A'
      0020F6 41                    5963 	.db #0x41	; 65	'A'
      0020F7 7F                    5964 	.db #0x7f	; 127
      0020F8 00                    5965 	.db #0x00	; 0
      0020F9 08                    5966 	.db #0x08	; 8
      0020FA 04                    5967 	.db #0x04	; 4
      0020FB 02                    5968 	.db #0x02	; 2
      0020FC 04                    5969 	.db #0x04	; 4
      0020FD 08                    5970 	.db #0x08	; 8
      0020FE 40                    5971 	.db #0x40	; 64
      0020FF 40                    5972 	.db #0x40	; 64
      002100 40                    5973 	.db #0x40	; 64
      002101 40                    5974 	.db #0x40	; 64
      002102 40                    5975 	.db #0x40	; 64
      002103 00                    5976 	.db #0x00	; 0
      002104 06                    5977 	.db #0x06	; 6
      002105 09                    5978 	.db #0x09	; 9
      002106 09                    5979 	.db #0x09	; 9
      002107 06                    5980 	.db #0x06	; 6
      002108 20                    5981 	.db #0x20	; 32
      002109 54                    5982 	.db #0x54	; 84	'T'
      00210A 54                    5983 	.db #0x54	; 84	'T'
      00210B 54                    5984 	.db #0x54	; 84	'T'
      00210C 78                    5985 	.db #0x78	; 120	'x'
      00210D 7F                    5986 	.db #0x7f	; 127
      00210E 44                    5987 	.db #0x44	; 68	'D'
      00210F 44                    5988 	.db #0x44	; 68	'D'
      002110 44                    5989 	.db #0x44	; 68	'D'
      002111 38                    5990 	.db #0x38	; 56	'8'
      002112 38                    5991 	.db #0x38	; 56	'8'
      002113 44                    5992 	.db #0x44	; 68	'D'
      002114 44                    5993 	.db #0x44	; 68	'D'
      002115 44                    5994 	.db #0x44	; 68	'D'
      002116 28                    5995 	.db #0x28	; 40
      002117 38                    5996 	.db #0x38	; 56	'8'
      002118 44                    5997 	.db #0x44	; 68	'D'
      002119 44                    5998 	.db #0x44	; 68	'D'
      00211A 44                    5999 	.db #0x44	; 68	'D'
      00211B 7F                    6000 	.db #0x7f	; 127
      00211C 38                    6001 	.db #0x38	; 56	'8'
      00211D 54                    6002 	.db #0x54	; 84	'T'
      00211E 54                    6003 	.db #0x54	; 84	'T'
      00211F 54                    6004 	.db #0x54	; 84	'T'
      002120 18                    6005 	.db #0x18	; 24
      002121 08                    6006 	.db #0x08	; 8
      002122 FE                    6007 	.db #0xfe	; 254
      002123 09                    6008 	.db #0x09	; 9
      002124 01                    6009 	.db #0x01	; 1
      002125 02                    6010 	.db #0x02	; 2
      002126 18                    6011 	.db #0x18	; 24
      002127 A4                    6012 	.db #0xa4	; 164
      002128 A4                    6013 	.db #0xa4	; 164
      002129 A4                    6014 	.db #0xa4	; 164
      00212A 78                    6015 	.db #0x78	; 120	'x'
      00212B 7F                    6016 	.db #0x7f	; 127
      00212C 04                    6017 	.db #0x04	; 4
      00212D 04                    6018 	.db #0x04	; 4
      00212E 04                    6019 	.db #0x04	; 4
      00212F 78                    6020 	.db #0x78	; 120	'x'
      002130 00                    6021 	.db #0x00	; 0
      002131 44                    6022 	.db #0x44	; 68	'D'
      002132 7D                    6023 	.db #0x7d	; 125
      002133 40                    6024 	.db #0x40	; 64
      002134 00                    6025 	.db #0x00	; 0
      002135 00                    6026 	.db #0x00	; 0
      002136 80                    6027 	.db #0x80	; 128
      002137 84                    6028 	.db #0x84	; 132
      002138 7D                    6029 	.db #0x7d	; 125
      002139 00                    6030 	.db #0x00	; 0
      00213A 41                    6031 	.db #0x41	; 65	'A'
      00213B 7F                    6032 	.db #0x7f	; 127
      00213C 10                    6033 	.db #0x10	; 16
      00213D 28                    6034 	.db #0x28	; 40
      00213E 44                    6035 	.db #0x44	; 68	'D'
      00213F 00                    6036 	.db #0x00	; 0
      002140 41                    6037 	.db #0x41	; 65	'A'
      002141 7F                    6038 	.db #0x7f	; 127
      002142 40                    6039 	.db #0x40	; 64
      002143 00                    6040 	.db #0x00	; 0
      002144 7C                    6041 	.db #0x7c	; 124
      002145 04                    6042 	.db #0x04	; 4
      002146 7C                    6043 	.db #0x7c	; 124
      002147 04                    6044 	.db #0x04	; 4
      002148 78                    6045 	.db #0x78	; 120	'x'
      002149 7C                    6046 	.db #0x7c	; 124
      00214A 04                    6047 	.db #0x04	; 4
      00214B 04                    6048 	.db #0x04	; 4
      00214C 04                    6049 	.db #0x04	; 4
      00214D 78                    6050 	.db #0x78	; 120	'x'
      00214E 38                    6051 	.db #0x38	; 56	'8'
      00214F 44                    6052 	.db #0x44	; 68	'D'
      002150 44                    6053 	.db #0x44	; 68	'D'
      002151 44                    6054 	.db #0x44	; 68	'D'
      002152 38                    6055 	.db #0x38	; 56	'8'
      002153 FC                    6056 	.db #0xfc	; 252
      002154 24                    6057 	.db #0x24	; 36
      002155 24                    6058 	.db #0x24	; 36
      002156 24                    6059 	.db #0x24	; 36
      002157 18                    6060 	.db #0x18	; 24
      002158 18                    6061 	.db #0x18	; 24
      002159 24                    6062 	.db #0x24	; 36
      00215A 24                    6063 	.db #0x24	; 36
      00215B 24                    6064 	.db #0x24	; 36
      00215C FC                    6065 	.db #0xfc	; 252
      00215D 7C                    6066 	.db #0x7c	; 124
      00215E 08                    6067 	.db #0x08	; 8
      00215F 04                    6068 	.db #0x04	; 4
      002160 04                    6069 	.db #0x04	; 4
      002161 08                    6070 	.db #0x08	; 8
      002162 08                    6071 	.db #0x08	; 8
      002163 54                    6072 	.db #0x54	; 84	'T'
      002164 54                    6073 	.db #0x54	; 84	'T'
      002165 54                    6074 	.db #0x54	; 84	'T'
      002166 20                    6075 	.db #0x20	; 32
      002167 04                    6076 	.db #0x04	; 4
      002168 3F                    6077 	.db #0x3f	; 63
      002169 44                    6078 	.db #0x44	; 68	'D'
      00216A 40                    6079 	.db #0x40	; 64
      00216B 20                    6080 	.db #0x20	; 32
      00216C 3C                    6081 	.db #0x3c	; 60
      00216D 40                    6082 	.db #0x40	; 64
      00216E 40                    6083 	.db #0x40	; 64
      00216F 40                    6084 	.db #0x40	; 64
      002170 3C                    6085 	.db #0x3c	; 60
      002171 1C                    6086 	.db #0x1c	; 28
      002172 20                    6087 	.db #0x20	; 32
      002173 40                    6088 	.db #0x40	; 64
      002174 20                    6089 	.db #0x20	; 32
      002175 1C                    6090 	.db #0x1c	; 28
      002176 3C                    6091 	.db #0x3c	; 60
      002177 40                    6092 	.db #0x40	; 64
      002178 30                    6093 	.db #0x30	; 48	'0'
      002179 40                    6094 	.db #0x40	; 64
      00217A 3C                    6095 	.db #0x3c	; 60
      00217B 44                    6096 	.db #0x44	; 68	'D'
      00217C 28                    6097 	.db #0x28	; 40
      00217D 10                    6098 	.db #0x10	; 16
      00217E 28                    6099 	.db #0x28	; 40
      00217F 44                    6100 	.db #0x44	; 68	'D'
      002180 1C                    6101 	.db #0x1c	; 28
      002181 A0                    6102 	.db #0xa0	; 160
      002182 A0                    6103 	.db #0xa0	; 160
      002183 A0                    6104 	.db #0xa0	; 160
      002184 7C                    6105 	.db #0x7c	; 124
      002185 44                    6106 	.db #0x44	; 68	'D'
      002186 64                    6107 	.db #0x64	; 100	'd'
      002187 54                    6108 	.db #0x54	; 84	'T'
      002188 4C                    6109 	.db #0x4c	; 76	'L'
      002189 44                    6110 	.db #0x44	; 68	'D'
      00218A 08                    6111 	.db #0x08	; 8
      00218B 08                    6112 	.db #0x08	; 8
      00218C 36                    6113 	.db #0x36	; 54	'6'
      00218D 41                    6114 	.db #0x41	; 65	'A'
      00218E 41                    6115 	.db #0x41	; 65	'A'
      00218F 00                    6116 	.db #0x00	; 0
      002190 00                    6117 	.db #0x00	; 0
      002191 FF                    6118 	.db #0xff	; 255
      002192 00                    6119 	.db #0x00	; 0
      002193 00                    6120 	.db #0x00	; 0
      002194 41                    6121 	.db #0x41	; 65	'A'
      002195 41                    6122 	.db #0x41	; 65	'A'
      002196 36                    6123 	.db #0x36	; 54	'6'
      002197 08                    6124 	.db #0x08	; 8
      002198 08                    6125 	.db #0x08	; 8
      002199 08                    6126 	.db #0x08	; 8
      00219A 04                    6127 	.db #0x04	; 4
      00219B 08                    6128 	.db #0x08	; 8
      00219C 10                    6129 	.db #0x10	; 16
      00219D 08                    6130 	.db #0x08	; 8
      00219E FF                    6131 	.db #0xff	; 255
      00219F FF                    6132 	.db #0xff	; 255
      0021A0 FF                    6133 	.db #0xff	; 255
      0021A1 FF                    6134 	.db #0xff	; 255
      0021A2 FF                    6135 	.db #0xff	; 255
                                   6136 	.area CSEG    (CODE)
                                   6137 	.area CONST   (CODE)
      0021A3                       6138 ___str_0:
      0021A3 52 50 4D 20 3D 20 25  6139 	.ascii "RPM = %lu "
             6C 75 20
      0021AD 0A                    6140 	.db 0x0a
      0021AE 00                    6141 	.db 0x00
                                   6142 	.area CSEG    (CODE)
                                   6143 	.area XINIT   (CODE)
                                   6144 	.area CABS    (ABS,CODE)
