#ifndef CH552_H
#define CH552_H

//Safe Mode
__sfr __at(0xA1) SAFE_MODE;

//CLK Config
__sfr __at(0xB9) CLOCK_CFG;

//Gpio 

//port1
__sbit __at(0x90) P1_0;
__sbit __at(0x91) P1_1;
__sbit __at(0x92) P1_2;
__sbit __at(0x93) P1_3;
__sbit __at(0x94) P1_4;
__sbit __at(0x95) P1_5;
__sbit __at(0x96) P1_6;
__sbit __at(0x97) P1_7;

//port2 is internal
//__sbit __at(0xA0) P2.0

//port3
__sbit __at(0xB0) P3_0;
__sbit __at(0xB1) P3_1;
__sbit __at(0xB2) P3_2;
__sbit __at(0xB3) P3_3;
__sbit __at(0xB4) P3_4;
__sbit __at(0xB5) P3_5;
__sbit __at(0xB6) P3_6;
__sbit __at(0xB7) P3_7;


// Interrupt Registers
__sfr __at(0xA8) IE;    // Interrupt Enable register
__sfr __at(0xE8) IE_EX; // Extended Interrupt Enable register
__sbit __at (0xAF) EA;  //  Global Interrupt Enable bit
//-----------------------------------------------------------------------------------------------------------------------
// Power Control Register
__sfr __at(0x87) PCON; // Power control register

//-----------------------------------------------------------------------------------------------------------------------
// Port Registers
__sfr __at(0x90) P1;        // Port1 register
__sfr __at(0x92) P1_MOD_OC; // P1 port output mode register
__sfr __at(0x93) P1_DIR_PU; // P1 port direction control and pull-up enable register

//-----------------------------------------------------------------------------------------------------------------------
// Timer Registers

//Timer0/1
__sfr __at(0x88) TCON; // Timer0/Timer1 configuration register
__sfr __at(0x89) TMOD; // Timer0/Timer1 modifier register
__sfr __at(0x8C) TH0; // Timer0 High byte
__sfr __at(0x8A) TL0; // Timer0 Low byte
__sfr __at(0x8D) TH1; // Timer1 High byte

//Timer2
__sfr __at(0xC8) T2CON; //Timer2 configuration register
__sfr __at(0xC9) T2MOD; // Timer2 modifier register
__sfr __at(0xCD) TH2; // Timer 2 counter high byte
__sfr __at(0xCC) TL2; // Timer 2 counter low byte
__sfr16 __at(0xCDCC) T2COUNT;// TL2 and TH2 constitute a 16-bit SFR
__sfr __at(0xCB) RCAP2H; //Count reload/capature 2 data register high byte
__sfr __at(0xCA) RCAP2L;//Count reload/capature 2 data register low byte
__sfr16 __at(0xCBCA) RCAP2;  //RCAP2L and RCAP2H constitute a 16-bit SFR
__sfr __at(0xCF) T2CAP1H ; //Timer2 capture 1 data high byte (read only)
__sfr __at(0xCE) T2CAP1L; //T2CAP1L and T2CAP1H constitute a 16-bit SFR
__sfr16 __at(0xCFCE) T2CAP1;  //T2CAP1L and T2CAP1H constitute a 16-bit SFR


//-----------------------------------------------------------------------------------------------------------------------
// UART Registers

__sfr __at(0x98) SCON; // uart config register
__sfr __at(0x99) SBUF; // uart buffer register

//-----------------------------------------------------------------------------------------------------------------------

// USB Control (controlled by bUC_RESET_SIE reset):
__sfr __at(0xD1) UDEV_CTRL;  // USB device port control — enable, speed
__sfr __at(0xE3) USB_DEV_AD; // Device address assigned by host

__sfr __at(0xDB) bUSB_RX_LEN; // USB receive length register

// USB Interrupts:
__sfr __at(0xE1) USB_INT_EN; // Enable USB interrupt sources
__sfr __at(0xE2) USB_CTRL;   // USB control register
__sfr __at(0xD8) USB_INT_FG; // Interrupt flags
__sfr __at(0XD9) USB_INT_ST; // Transfer status

// Endpoint register:
__sfr16 __at(0xEC) UEP0_DMA; // UEP0_DMA_L and UEP0_DMA_H constitute a 16-bit SFR
__sfr __at(0xDC) UEP0_CTRL;  // Endpoint 0 response control
__sfr __at(0xDD) UEP0_T_LEN; // Endpoint0 transmission length register

__sfr16 __at(0xEE) UEP1_DMA;  // UEP1_DMA_L and UEP1_DMA_H constitute a 16-bit SFR
__sfr __at(0xD2) UEP1_CTRL;  // Endpoint 1 response control
__sfr __at(0xD3) UEP1_T_LEN; // Endpoint1 transmission length register

__sfr16 __at(0xE4) UEP2_DMA; // UEP2_DMA_L and UEP2_DMA_H constitute a 16-bit SFR
__sfr __at(0xD4) UEP2_CTRL;  // Endpoint 2 response control
__sfr __at(0xD5) UEP2_T_LEN;

// Endpoint mode control registers:
__sfr __at(0xEB) UEP2_3_MOD; // Endpoint2, endpoint3 mode control register
__sfr __at(0xEA) UEP4_1_MOD; // Endpoint1, endpoint4 mode control register

//-----------------------------------------------------------------------------------------------------------------------
//SPI registers
__sfr __at(0xFC) SPI0_SETUP;
//__sfr __at(0xFB) SPI0_S_PRE
__sfr __at(0xFB) SPI0_CK_SE;
__sfr __at(0xFA) SPI0_CTRL;
__sfr __at(0xF9) SPI0_DATA;
__sfr __at(0xF8) SPI0_STAT;

//************************************************************************************************************************

// MASK_SYS_CK_SEL
#define F_24M 0x06
#define F_16M 0x05 
#define F_12M 0x04
#define F_6M 0x03
#define F_3M  0x02
#define F_750K 0x01
#define F_187P5K 0x00
// IE: interrupt enable register
//#define EA 0x80
#define E_DIS 0x40
#define ET2 0x20
#define ES 0x10
#define ET1 0x08
#define EX1 0x04
#define ET0 0x02
#define EX0 0x01

// IE_EX: Extend interrupt enable register
#define IE_WDOG 0x80
#define IE_GPIO 0x40
#define IE_PWMX 0x20
#define IE_UART1 0x10
#define IE_ADC 0x08
#define IE_USB 0x04
#define IE_TKEY 0x02
#define IE_SPI0 0x01

// PCON
#define SMOD 0x80
// #define Reserved   0x40
#define bRST_FLAG1 0x20
#define bRST_FLAG0 0x10
#define GF1 0x08
#define GF0 0x04
#define PD 0x02
// #define Reserved   0x01

// TCON
#define TF1 0x80
#define TR1 0x40
#define TF0 0x20
#define TR0 0x10
#define IE1 0x08
#define IT1 0x04
#define IE0 0x02
#define IT0 0x01

//T2CON
#define TF2_CAP1F 0x80 //Timer2 overflow interrupt flag (bT2_CAP1_EN=0) or Timer2 capture 1 interrupt flag (bT2_CAP1_EN =1)
#define EXF2   0x40 //Timer2 external trigger flag
#define RCLK   0x20 //UART0 receive clock selection
#define TCLK   0x10 //UART0 transmit clock selection
#define EXEN2  0x08 //T2EX trigger enable bit
#define TR2    0x04 //Timer2 startup/stop bit
#define C_T2   0x02 //Timer2 clock source selection bit
#define CP_RL2 0x01 //Timer2 function selection bit. This bit should be forced to be 0 if RCLK or TCLK is 1.


// TMOD
#define bT1_GATE 0x80
#define bT1_CT 0x40
#define bT1_M1 0x20
#define bT1_M0 0x10
#define bT0_GATE 0x08
#define bT0_CT 0x04
#define bT0_M1 0x02
#define bT0_M0 0x01

// T2MOD
#define bTMR_CLK 0x80
#define bT2_CLK 0x40
#define bT1_CLK 0x20
#define bT0_CLK 0x10
#define bT2_CAP_M1 0x08
#define bT2_CAP_M0 0x04
#define T2OE 0x02
#define bT2_CAP1_EN 0x01

// SCON
#define SM0 0x80
#define SM1 0x40
#define SM2 0x20
#define REN 0x10
#define TB 0x08
#define RB8 0x04
#define TI 0x02
#define RI 0x01

// USB
//  UDEV_CTRL (bUC_RESET_SIE)
#define bUD_PD_DIS 0x80
#define bUD_DP_PIN 0x20
#define bUD_DM_PIN 0x10
#define bUD_LOW_SPEED 0x04
#define bUD_GP_BIT 0x02
#define bUD_PORT_EN 0x01

// USB_INT_EN
#define bUIE_DEV_SOF 0x80
#define bUIE_DEV_NAK 0x40
#define bUIE_FIFO_OV 0x10
#define bUIE_SUSPEND 0x04
#define bUIE_TRANSFER 0x02
#define bUIE_BUS_RST 0x01

// USB CTRL
// Reserved			0x80
#define bUC_LOW_SPEED 0x40
#define bUC_DEV_PU_EN 0x20 // also bUC_SYS_CTRL1
#define bUC_SYS_CTRL0 0x10
#define bUC_INT_BUSY 0x08
#define bUC_RESET_SIE 0x04
#define bUC_CLR_ALL 0x02
#define bUC_DMA_EN 0x01

// USB_INT_FG
#define UIF_TRANSFER 0x02
#define UIF_BUS_RST 0x01 // USB_INT_FG
#define UIF_TRANSFER 0x02
#define UIF_BUS_RST 0x01
#define U_TOG_OK  0x40  // bit 6 of USB_INT_FG

// USB_INT_ST
#define bUIS_IS_NAK 0x80
#define bUIS_TOG_OK 0x40

// endpoint toggle
#define bUEP_T_TOG 0x40
#define bUEP_R_TOG 0x80
#define bUEP_R_RES1 0x08
#define bUEP_R_RES0 0x04
#define bUEP_T_RES1 0x02
#define bUEP_T_RES0 0x01

// UEPn_CTRL
#define bUEP_R_RES_STALL 0x0C // bits 3:2 = 11
#define bUEP_T_RES_STALL 0x03 // bits 1:0 = 11
#define bUEP_R_RES_ACK 0x00   // bits 3:2 = 00
#define bUEP_T_RES_NAK 0x02   // bits 1:0 = 10
#define bUEP_R_RES_NAK 0x08   // bits 3:2 = 10
#define bUEP_R_RES_ACK 0x00
#define bUEP_T_RES_ACK 0x00

#define MASK_UEP_T_RES  0x03
#define MASK_UEP_R_RES  0x0C
#define bUEP_R_RES_NAK  0x08   

//USB Token
// USB_INT_ST
#define bUIS_IS_NAK 0x80
#define bUIS_TOG_OK 0x40

#define MASK_UIS_TOKEN 0x30
#define UIS_TOKEN_OUT 0x00
#define UIS_TOKEN_SOF 0x10
#define UIS_TOKEN_IN 0x20
#define UIS_TOKEN_SETUP 0x30

#define MASK_UIS_ENDP 0x0F

//USB_DEV_AD
#define bUDA_GP_BIT 0x80
#define MASK_USB_ADDR 0x40

//UEP2_3_MOD
#define bUEP2_RX_EN  0x08
#define bUEP2_TX_EN  0x04
#define bUEP2_BUF_MOD 0x01
#define bUEP3_RX_EN  0x80
#define bUEP3_TX_EN  0x40

//UEP4_1_MOD
#define bUEP1_TX_EN  0x40  // from UEP4_1_MOD

//SPI
#define S0_MOSI_OE 0x40 // 1 SPI0 MOSI output enabled.
#define S0_SCK_OE 0x20	// 1: SPI0 SCK output enabled
#define S0_CLR_ALL 0x02 // 1: Empty SPI0 interrupt flag and FIFO.

#define S0_MOSI_OE 0x40 // 1 SPI0 MOSI output enabled.
#define S0_SCK_OE 0x20	// 1: SPI0 SCK output enabled
#define S0_CLR_ALL 0x02 // 1: Empty SPI0 interrupt flag and FIFO.

#define S0_IE_FIFO_OV 0x40 //
#define S0_IE_BYTE 0x10	   // Data byte transfer completed interrupt enable bit
#define S0_IF_BYTE 0x10	   // Data byte transmit done interrupt flag bit 1: One byte transmission is done.
#define S0_T_FIFO 0x04	   // SPI0 transmit FIFO count. 0 and 1 both are valid.
#define S0_FREE 0x08
#define S0_AUTO_IF 0x01 // Byte receive done interrupt flag auto reset enable bit through FIFO effective operation

#define IE_SPI0 0x01 // SPI0 interrupt enable bit
#endif
  
