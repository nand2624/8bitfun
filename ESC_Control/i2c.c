
#include "pins.h"
#include "../src/nop_delays.h"

// I2C Bit-Bang 400khz
void i2c_start(void)
{
    // both pins are high (idle condition)
    SDA = 1;
    SCL = 1;
    I2C_delay();
    SDA = 0;     // toggle SDA low
    I2C_delay(); // wait for 1Hz
    SCL = 0;     // then toggle SCL 0 to claim the bus
}

void i2c_stop(void)
{
    SDA = 0;
    I2C_delay();
    SCL = 1;     // toggle SCL high
    I2C_delay(); // wait
    SDA = 1;     // then toggle SDA high to signal end of transmission
}

uint8_t i2c_write(uint8_t byte)
{

    for (uint8_t i = 0; i < 8; i++) // send address
    {
        SDA = (0x80 & byte) ? 1 : 0; // set SDA state using a mask
        byte <<= 1;                  // shift the MSB by 1 bit
        NOP5();
        SCL = 1;     // toggle SCL high
        I2C_delay(); // wait for 1Hz
        SCL = 0;     // toggle SCL low
    }
    // release bus
    SDA = 1;
    SCL = 1;
    I2C_delay();
    uint8_t ack = !SDA; // read SDA pins and assign inverted ACK (gpio pin should be configured as quasi)
    SCL = 0;
    return ack;
}

uint8_t i2c_write32(uint32_t wide_byte)
{

    uint8_t ack = 1;
    i2c_start();
    i2c_write(0x55);                       // Dummy byte for testing
    i2c_write((uint8_t)(wide_byte >> 24)); // byte 3 (MSB)
    i2c_write((uint8_t)(wide_byte >> 16)); // byte 2
    i2c_write((uint8_t)(wide_byte >> 8));  // byte 1
    i2c_write((uint8_t)(wide_byte));       // byte 0 (LSB)
    i2c_stop();
    return ack; // 1 only if every byte was ACKed
}
