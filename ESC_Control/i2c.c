//I2C Bit-Bang 400khz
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

void i2c_write(uint8_t byte)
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
    byte = ack; // assign inverted ack as return flag
}
