#ifndef MAIN_H
#define MAIN_H

uint16_t crc_calc(uint16_t throttle, uint8_t request_telemetry);
void send_dshot_frame(uint16_t frame);
uint8_t dshot_arm_nonblocking(void);

void timer2_Init(void);
void timer2_isr(void) __interrupt(5);
void timer0_Init(void);
// void timer0_isr(void) __interrupt(0);

uint16_t dshot_tel_frame(void);

void i2c_start(void);
void i2c_stop(void);
uint8_t i2c_write(uint8_t byte);

void oled_cmd(uint8_t c);
void oled_init(void);
void oled_set_cursor(uint8_t page, uint8_t col);
void oled_clear(void);
void oled_putc(uint8_t idx);
void oled_put_str(uint8_t input_str[32], size_t len);
uint8_t i2c_write32(uint32_t wide_byte);
uint16_t dshot_tel_decode_erpm(uint32_t gcr20, uint32_t *erpm_out);

#endif
