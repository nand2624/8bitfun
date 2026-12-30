// usage guide
// step1 : Init Oled
// step2 :Clear oled
// step3 :set cursor
// step4 :put character or string

#include "i2c.c"
#include "oled.h"

void oled_cmd(uint8_t c)
{
    i2c_start();
    i2c_write(OLED_ADDR);
    i2c_write(0x00); // control byte: next byte is a command
    i2c_write(c);
    i2c_stop();
}

void oled_init(void)
{
    // wait ~100 ms after power-up before this
    oled_cmd(0xAE); // display off
    oled_cmd(0xD5);
    oled_cmd(0x80); // clock divide / oscillator
    oled_cmd(0xA8);
    oled_cmd(0x3F); // multiplex ratio = 64 rows
    oled_cmd(0xD3);
    oled_cmd(0x00); // display offset = 0
    oled_cmd(0x40); // start line = 0
    oled_cmd(0x8D);
    oled_cmd(0x14); // charge pump ON
    oled_cmd(0x20);
    oled_cmd(0x00); // horizontal addressing mode
    oled_cmd(0xA1); // segment remap (flip X)
    oled_cmd(0xC8); // COM scan direction (flip Y)
    oled_cmd(0xDA);
    oled_cmd(0x12); // COM pins config
    oled_cmd(0x81);
    oled_cmd(0xCF); // contrast
    oled_cmd(0xD9);
    oled_cmd(0xF1); // pre-charge period
    oled_cmd(0xDB);
    oled_cmd(0x40); // VCOMH deselect level
    oled_cmd(0xA4); // output follows RAM contents
    oled_cmd(0xA6); // normal (not inverted)
    oled_cmd(0xAF); // display ON
}

void oled_set_cursor(uint8_t page, uint8_t col)
{
    i2c_start();
    i2c_write(OLED_ADDR);
    i2c_write(0x00); // commands follow
    i2c_write(0x21); // column range
    i2c_write(col);
    i2c_write(127);
    i2c_write(0x22); // page range
    i2c_write(page);
    i2c_write(7);
    i2c_stop();
}

void oled_clear(void)
{
    oled_set_cursor(0, 0);
    i2c_start();
    i2c_write(OLED_ADDR);
    i2c_write(0x40); // data follows
    for (uint16_t i = 0; i < 1024; i++)
        i2c_write(0x00);
    i2c_stop();
}
void oled_putc(uint8_t idx) // idx = row index in the table
{
    uint16_t ptr_index = (idx - 32) * 5;
    i2c_start();
    i2c_write(OLED_ADDR);
    i2c_write(0x40);
    for (uint8_t i = 0; i < 5; i++)
    {
        i2c_write(OLED_FONT[ptr_index]);
        ptr_index = ptr_index + 1;
    }
    i2c_write(0x00); // 1 blank column between characters
    i2c_stop();
}

void oled_put_str(uint8_t input_str[32], size_t len)
{
    // uint8_t str_size = sizeof(input_str);
    for (uint8_t i = 0; i < len; i++)
    {
        if (input_str[i] == '\n')
        {
            return;
        }

        oled_putc(input_str[i]);
    }
}
