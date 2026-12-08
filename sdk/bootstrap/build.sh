arm-none-eabi-gcc -mcpu=arm7tdmi -mlittle-endian -nostdlib -T gba.ld -o test.elf bootstrap.S
arm-none-eabi-objcopy -O binary test.elf test.bin
#cartridge hdr gen -o test.gba -b test.bin
