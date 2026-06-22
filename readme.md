# Fun with 8-bit

This repo contains example programs written as a learning exercise while mostly refering to datasheet and few sdk examples.
For more details, refer to this blogpost. (todo link the blogpost)

![CH552 protoboard](./Pics/ch552_proto.png)

## Getting started

</br>
1 . Clone the repository

 ``` git
  git clone https://github.com/Nandish-KK/8bitfun.git
```
</br>
2 . Create a virtual Python environment and activate it.

 ``` bash
   python3 -m venv .venv
   source ./venv/bin/activate
```
</br>
3 . Install dependencies.

 ``` bash
   pip install pyusb pyserial ch55xtool
   sudo apt install makebin
```

</br>
4 . Connect the CH552 device to USB in flash mode and execute the flashing script with the corresponding example code.

``` bash
   ./flash.sh blink.c
``` 


</br>

# Reference

BlinkLabs CH55x sdcc port:

https://github.com/Blinkinlabs/ch554_sdcc

