AS=arm-none-eabi-as
LD=arm-none-eabi-ld
GCC=arm-none-eabi-gcc
OBJCOPY=arm-none-eabi-objcopy
OBJDUMP=arm-none-eabi-objdump

all: blink.elf

blink.elf: startup.s main.s linker.ld
	$(AS) -mcpu=cortex-m4 -mthumb startup.s -o startup.o
	$(AS) -mcpu=cortex-m4 -mthumb main.s -o main.o
	$(LD) -T linker.ld startup.o main.o -o blink.elf
	$(OBJCOPY) -O binary blink.elf blink.bin
	$(OBJDUMP) -D blink.elf > blink.lst

clean:
	rm -f *.o *.elf *.bin *.lst
