
// This example creates a virtual COM port using CDC interface.
// The baud rate on uart is fixed to 9600 and expect some data loss while
// transfering more than
// 64 bytes from uart0 to usb serial.
//(todo, implement double buffer)

#include "register.h"
#include <stdint.h>
#include <stdio.h>
#include <string.h>

#define DEFAULT_ENDP0_SIZE 64
#define DEFAULT_ENDP1_SIZE 64
#define DEFAULT_ENDP2_SIZE 128

#define PACKET_LEN 7 // length(1 byte) + payload (5 bytes) + checksum (1 byte)

volatile uint8_t uart_tx_done = 0; // uart done flag
volatile uint8_t get_usb_desc_flag = 0;

// global variable to store pending address
volatile uint8_t new_addr = 0;

// USB
volatile uint8_t USBByteCount = 0;   // bytes received on EP2
volatile uint8_t USBBufOutPoint = 0; // read pointer into Ep2Buffer
volatile uint8_t cdc_ready = 0;
volatile uint8_t USB_RX_FG = 0;

// UART
volatile uint8_t uart_rx_done = 0; // uart done flag
volatile uint8_t uart_rx_len = 0;  // uart packet length *

// STEPPER
volatile uint16_t stepper_delay = 10;
volatile uint8_t current_step = 0;
volatile uint8_t dir = 0;            // 1 for CW , 0 for CC
volatile uint8_t delay = 0;          // Delay timer flag
volatile uint8_t stepper_status = 0; // start/stop

volatile uint8_t packet_len;
struct Packet
{
  uint8_t dir;
  uint16_t steps;
  uint16_t speed;
};

struct Packet stepper_packet;

__code uint8_t step_seq[4] = {
    0x50, 0x60, 0xA0,
    0x90}; // gpio state array for stepper (__code; lives in flash)

const __code uint8_t *pDescr; // pointer to current position in descriptor

//__xdata uint8_t msg[] = "Hello World, This is a USB Serial test.";

uint16_t SetupLen; // bytes remaining to send
uint8_t SetupReq;  // current request type

__xdata __at(0x0000) uint8_t Ep0Buffer[DEFAULT_ENDP0_SIZE];
__xdata __at(0x0040) uint8_t Ep1Buffer[DEFAULT_ENDP1_SIZE]; // EP1 IN  - CDC notifications
__xdata __at(0x0080) uint8_t Ep2Buffer[DEFAULT_ENDP2_SIZE]; // 128bytes 64 RX + 64 TX

//__xdata uint8_t uart_buffer[64];

#define Ep2RxBuffer (Ep2Buffer)      // RX at offset 0
#define Ep2TxBuffer (Ep2Buffer + 64) // TX at offset 64

__code uint8_t dev_descriptor[18] = {
    0x12,       // bLength: 18 bytes
    0x01,       // bDescriptorType: Device
    0x10, 0x01, // bcdUSB: USB 1.1
    0x02,       // bDeviceClass: CDC
    0x00,       // bDeviceSubClass
    0x00,       // bDeviceProtocol
    0x40,       // bMaxPacketSize: 8 bytes for endpoint 0
    0x48, 0x43, // idVendor: 0x4348 (WCH)
    0xE0, 0x55, // idProduct: 0x55E0
    0x00, 0x01, // bcdDevice: version 1.0
    0x00,       // iManufacturer: no string
    0x00,       // iProduct: no string
    0x00,       // iSerialNumber: no string
    0x01        // bNumConfigurations: 1
};
__code uint8_t cfg_descriptor[] = {
    // Configuration Descriptor
    0x09, 0x02, 0x4B, 0x00, 0x02, 0x01, 0x00, 0x80, 0x32,

    // Interface Association Descriptor
    0x08, 0x0B, 0x00, 0x02, 0x02, 0x02, 0x01, 0x00,

    // CDC Control Interface
    0x09, 0x04, 0x00, 0x00, 0x01, 0x02, 0x02, 0x01, 0x00,

    // Header Functional Descriptor
    0x05, 0x24, 0x00, 0x10, 0x01,

    // Call Management Descriptor
    0x05, 0x24, 0x01, 0x00, 0x01,

    // Abstract Control Management Descriptor
    0x04, 0x24, 0x02, 0x02,

    // Union Descriptor
    0x05, 0x24, 0x06, 0x00, 0x01,

    // CDC Notification Endpoint EP1 IN
    0x07, 0x05, 0x81, 0x03, 0x08, 0x00, 0xFF,

    // CDC Data Interface
    0x09, 0x04, 0x01, 0x00, 0x02, 0x0A, 0x00, 0x00, 0x00,

    // Data Endpoint EP2 IN
    0x07, 0x05, 0x82, 0x02, 0x40, 0x00, 0x00,

    // Data Endpoint EP2 OUT
    0x07, 0x05, 0x02, 0x02, 0x40, 0x00, 0x00};

/* void uart0_isr(void) __interrupt(4)
{
  static uint8_t index = 0; // isr variable for array index

  if (SCON & 0x02)
  {
    SCON &= ~0x02; // clear tx interrupt
    uart_tx_done = 1;
  }

  if (SCON & 0x01)
  {
    SCON &= ~0x01;          // clear rx interrupt
    unsigned char c = SBUF; // copy buffer to a local variable
    if (c == '\n')          // check for endline
    {
      uart_buffer[index] = c; // copy the last character.
      uart_rx_done = 1;       // set rx done flag
      uart_rx_len =
          index + 1; // copy the index as length and add 1 for total byte count.
      index = 0;     // reset the index
    }

    else if (index <= sizeof(uart_buffer))
    {
      uart_buffer[index] = c;
      index++;
    }
    else if (index > sizeof(uart_buffer))
    {
      uart_rx_done = 1;
      uart_rx_len = sizeof(uart_buffer);
      index = 0;
    }
  }
} */

void timer0_isr(void) __interrupt(1)
{
  static uint16_t count = 0;
  TH0 = 0xE8; // start count from 59536, high byte (65536-59536 = 6000, At 6MHz, 6000 counts generate 1ms delay)
  TL0 = 0x90; // start count from 59536, low byte

  count++;

  if (count >= stepper_packet.speed)
  {
    count = 0;
    delay = 1;
  }
}

/* void uart_init(void)
{
  PCON |= SMOD;     // set UART Timer mode
  SCON = SM1 | REN; // configure uart registers
  IE |= EA | ES;    // enable uart interrupt
} */

void usb_packet_rx(void)
{
  uint8_t len;
  uint8_t checksum = 0;
  uint8_t nack_buf[] = "0"; // nack flag
  uint8_t ack_buf[] = "1";  // ack flag

  if (USBByteCount != 0)
  {

    len = Ep2RxBuffer[0];

    if (len != PACKET_LEN)
    {
      // Send NACK
      memcpy(Ep2TxBuffer, nack_buf, sizeof(nack_buf));
      UEP2_T_LEN = sizeof(nack_buf);
      UEP2_CTRL = UEP2_CTRL & ~MASK_UEP_T_RES | bUEP_T_RES_ACK; // ACK
      return;
    }

    // verify checksum
    for (uint8_t i = 1; i <= len - 1; i++) // include checksum byte itself (index len) in XOR
    {
      checksum ^= Ep2RxBuffer[i];
    }

    if (checksum == 0) // checksum valid
    {                  // copy parameters from usb buffer to struct
      stepper_packet.dir = Ep2RxBuffer[1];
      stepper_packet.steps = (uint16_t)Ep2RxBuffer[2] | ((uint16_t)Ep2RxBuffer[3] << 8);
      stepper_packet.speed = (uint16_t)Ep2RxBuffer[4] | ((uint16_t)Ep2RxBuffer[5] << 8);

      /*       // Send ACK
            memcpy(Ep2TxBuffer, ack_buf, sizeof(ack_buf));
            UEP2_T_LEN = sizeof(ack_buf);
            UEP2_CTRL = UEP2_CTRL & ~MASK_UEP_T_RES | bUEP_T_RES_ACK; // ACK */
    }
    else
    {
      // Send NACK
      memcpy(Ep2TxBuffer, nack_buf, sizeof(nack_buf));
      UEP2_T_LEN = sizeof(nack_buf);
      UEP2_CTRL = UEP2_CTRL & ~MASK_UEP_T_RES | bUEP_T_RES_ACK; // USB_ACK
      return;
    }

    // debug
    /*Ep2TxBuffer[0] = stepper_packet.dir;
    Ep2TxBuffer[1] = stepper_packet.steps;      // LSB first
    Ep2TxBuffer[2] = stepper_packet.steps >> 8; // MSB second
    Ep2TxBuffer[3] = stepper_packet.speed;      // LSB first
    Ep2TxBuffer[4] = stepper_packet.speed >> 8; // MSB second

    UEP2_T_LEN = 5;                                           // echo back the received data
    UEP2_CTRL = UEP2_CTRL & ~MASK_UEP_T_RES | bUEP_T_RES_ACK; // USB_ACK */
  }
}
void timer_0_init(void)
{
  P1_MOD_OC &= 0x0F;          // set output in push-pull config
  T2MOD = bTMR_CLK | bT0_CLK; // set fast mode
  TMOD = bT0_M0;              // 16 bit mode
  TCON = TR0;                 // Initialize timer 0 and timer 1
  IE |= EA | ET0;             // Enable global, uart interrupt and timer0 interrput
}

void usb_init(void)
{
  USB_CTRL = 0x00; // clear usb ctrl register
  USB_CTRL = bUC_DEV_PU_EN | bUC_INT_BUSY |
             bUC_DMA_EN; // enable pull up resistors, auto respond busy while in
                         // in isr and enable DMA interrupt
  USB_DEV_AD = 0x00;     // set initial address to 0
  // USB_CTRL |= bUC_LOW_SPEED; //USB bus signal transfer rate selection bit
  // UDEV_CTRL |= buD_LOW_SPEED; //USB device physical port low speed mode
  // enable bit
  UDEV_CTRL =
      bUD_PD_DIS | bUD_PORT_EN; // disable the pull down resistors (reset value
                                // is already 1) and enable physical port.
}

void usb_INT_cfg(void)
{
  USB_INT_EN = bUIE_SUSPEND | bUIE_TRANSFER |
               bUIE_BUS_RST; // enable suspend/wake, usb transfer complete and
                             // bus reset even interrupts.
  USB_INT_FG |= 0x1F;        // writing one clears the bits?
  IE_EX |= IE_USB;           // enable usb interrupt from the extended interrupt register
  IE |= EA;                  // enable global interrupt
}

void usb_device_end_point_cfg(void)
{
  UEP0_DMA = (uint16_t)Ep0Buffer;
  UEP1_DMA = (uint16_t)Ep1Buffer;
  UEP2_DMA = (uint16_t)Ep2Buffer;

  // enable EP1 TX and EP2 TX+RX
  UEP4_1_MOD = bUEP1_TX_EN;
  UEP2_3_MOD = bUEP2_TX_EN | bUEP2_RX_EN;

  // EP0: ready to receive, not ready to transmit
  UEP0_CTRL = bUEP_R_RES_ACK | bUEP_T_RES_NAK;
  UEP0_T_LEN = 0;

  // EP1: notification, NAK until we have something to send
  UEP1_CTRL = bUEP_T_RES_NAK;
  UEP1_T_LEN = 0;

  // EP2: ready to receive, NAK on TX until we have data
  UEP2_CTRL = bUEP_R_RES_ACK | bUEP_T_RES_NAK;
  UEP2_T_LEN = 0;

  /*   SBUF = UEP2_DMA >> 8;
    while (!(SCON & TI))
      ;
    SCON &= ~TI;
    SBUF = UEP2_DMA & 0xFF;
    while (!(SCON & TI))
      ;
    SCON &= ~TI; */
}

void usb_isr(void) __interrupt(8)
{
  uint8_t len;

  if (USB_INT_FG & UIF_BUS_RST)
  {
    USB_DEV_AD = 0;
    UEP0_T_LEN = 0;
    UEP0_CTRL = bUEP_R_RES_ACK | bUEP_T_RES_NAK;
    USB_INT_FG |= UIF_BUS_RST;
  }

  if (USB_INT_FG & UIF_TRANSFER)
  {
    switch (USB_INT_ST & (MASK_UIS_TOKEN | MASK_UIS_ENDP))
    {

    case (UIS_TOKEN_SETUP | 0):
      len = bUSB_RX_LEN;
      if (len == 8)
      {
        uint8_t req = Ep0Buffer[1]; // save before buffer gets overwritten
        uint8_t type = Ep0Buffer[3];
        uint8_t wValL = Ep0Buffer[2];
        uint8_t wLenL = Ep0Buffer[6];

        if (req == 0x06) // GET_DESCRIPTOR
        {
          if (type == 0x01) // Device descriptor
          {
            // use wLenL instead of Ep0Buffer[6]
            pDescr = dev_descriptor;
            SetupLen = sizeof(dev_descriptor);
            if (SetupLen > Ep0Buffer[6])
              SetupLen = Ep0Buffer[6];
            len = SetupLen > DEFAULT_ENDP0_SIZE ? DEFAULT_ENDP0_SIZE : SetupLen;
            memcpy(Ep0Buffer, pDescr, len);
            SetupLen -= len;
            pDescr += len;
            UEP0_T_LEN = len;
            UEP0_CTRL =
                bUEP_R_TOG | bUEP_T_TOG | bUEP_R_RES_ACK | bUEP_T_RES_ACK;
          }
          else if (Ep0Buffer[3] == 0x02) // Configuration descriptor
          {
            pDescr = cfg_descriptor;
            SetupLen = sizeof(cfg_descriptor);
            if (SetupLen > Ep0Buffer[6])
              SetupLen = Ep0Buffer[6];
            len = SetupLen > DEFAULT_ENDP0_SIZE ? DEFAULT_ENDP0_SIZE : SetupLen;
            memcpy(Ep0Buffer, pDescr, len);
            SetupLen -= len;
            pDescr += len;
            UEP0_T_LEN = len;
            UEP0_CTRL =
                bUEP_R_TOG | bUEP_T_TOG | bUEP_R_RES_ACK | bUEP_T_RES_ACK;
          }
          else // unsupported descriptor
          {
            UEP0_T_LEN = 0;
            UEP0_CTRL =
                bUEP_R_TOG | bUEP_T_TOG | bUEP_R_RES_STALL | bUEP_T_RES_STALL;
          }
        }
        else if (Ep0Buffer[1] == 0x05) // SET_ADDRESS
        {
          new_addr = Ep0Buffer[2];
          SetupReq = 0x05;
          UEP0_T_LEN = 0;
          UEP0_CTRL = bUEP_R_TOG | bUEP_T_TOG | bUEP_R_RES_ACK | bUEP_T_RES_ACK;
        }
        else if (Ep0Buffer[1] == 0x09) // SET_CONFIGURATION
        {
          UEP0_T_LEN = 0;
          UEP0_CTRL = bUEP_R_TOG | bUEP_T_TOG | bUEP_R_RES_ACK | bUEP_T_RES_ACK;
        }
        else if (Ep0Buffer[1] == 0x20) // SET_LINE_CODING
        {
          UEP0_T_LEN = 0;
          UEP0_CTRL = bUEP_R_TOG | bUEP_T_TOG | bUEP_R_RES_ACK | bUEP_T_RES_ACK;
        }

        else if (Ep0Buffer[1] == 0x22) // SET_CONTROL_LINE_STATE
        {
          if (Ep0Buffer[2] !=
              0) // wValue low byte - DTR/RTS set means port opened
          {
            cdc_ready = 1;
          }
          else
          {
            cdc_ready = 0; // port closed
          }
          UEP0_T_LEN = 0;
          UEP0_CTRL = bUEP_R_TOG | bUEP_T_TOG | bUEP_R_RES_ACK | bUEP_T_RES_ACK;
        }
      }
      break;

    case (UIS_TOKEN_IN | 0):
      if (SetupLen > 0) // more data to send
      {
        len = SetupLen > DEFAULT_ENDP0_SIZE ? DEFAULT_ENDP0_SIZE : SetupLen;
        memcpy(Ep0Buffer, pDescr, len);
        SetupLen -= len;
        pDescr += len;
        UEP0_T_LEN = len;
        UEP0_CTRL ^= bUEP_T_TOG; // toggle DATA0/DATA1
      }
      else // all data sent
      {
        if (SetupReq == 0x05) // SET_ADDRESS
        {
          USB_DEV_AD = (USB_DEV_AD & bUDA_GP_BIT) | new_addr;
          new_addr = 0;
        }
        SetupReq = 0;
        UEP0_T_LEN = 0;
        UEP0_CTRL = bUEP_R_RES_ACK | bUEP_T_RES_NAK;
      }
      break;

    case (UIS_TOKEN_OUT | 0):
      UEP0_T_LEN = 0;
      UEP0_CTRL = bUEP_R_RES_ACK | bUEP_T_RES_NAK;
      break;

    case (UIS_TOKEN_IN | 1): // EP1 IN - CDC notification
      UEP1_T_LEN = 0;
      UEP1_CTRL = UEP1_CTRL & ~MASK_UEP_T_RES | bUEP_T_RES_NAK;
      break;

    case (UIS_TOKEN_IN | 2):
      UEP2_T_LEN = 0;
      UEP2_CTRL = UEP2_CTRL & ~MASK_UEP_T_RES | bUEP_T_RES_NAK;
      UEP2_CTRL ^= bUEP_T_TOG; // toggle DATA0/DATA1 for next packet

      break;

    case (UIS_TOKEN_OUT | 2):

      USBByteCount = bUSB_RX_LEN;
      USBBufOutPoint = 0;
      UEP2_CTRL = UEP2_CTRL & ~MASK_UEP_R_RES | bUEP_R_RES_NAK;
      UEP2_CTRL ^= bUEP_R_TOG; // toggle DATA0/DATA1 for next packet
      USB_RX_FG = 1;           // set usb rx flag

      break;

    default:
      break;
    }

    USB_INT_FG |= UIF_TRANSFER;
  }
}

void main(void)
{
  usb_init();                 // Init USB
  usb_device_end_point_cfg(); // configure end points
  usb_INT_cfg();              // configure usb interrupts
  timer_0_init();             // Init timers
                              // uart_init();                // Init UART

  while (1)
  {

    if (USB_RX_FG && stepper_status == 0)
    {
      P1 ^= 0x02;      // debug
      TCON & ~TR0;     // disable timer 0
      usb_packet_rx(); // copy the data

      UEP2_CTRL = UEP2_CTRL & ~MASK_UEP_R_RES | bUEP_R_RES_ACK; // USB_Receive_ACK
      USB_RX_FG = 0;                                            // reset usb rx flag

      stepper_status = 1; // Initialize stepper Sequence
      TCON & TR0;         // enable timer 0
      P1 ^= 0x02;      // debug
    }

    if (stepper_status == 1)
    {
      while (stepper_packet.steps != 0)
      {
        TCON &= ~TR0; // stop timer
        TH0 = 0xE8;   // reload
        TL0 = 0x90;
        delay = 0;
        TCON |= TR0; // restart

        if (stepper_packet.dir == 0)
        {
          current_step = (current_step + 1) % 4;
        }

        else
        {
          current_step = (current_step + 3) % 4;
        }

        P1 = (P1 & 0x0F) | step_seq[current_step];

        while (delay != 1)
          ;

        stepper_packet.steps--;
      }
      stepper_status = 0;
    }
  }
}
