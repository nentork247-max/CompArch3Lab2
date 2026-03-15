CROSS = arm-none-eabi

CC = $(CROSS)-gcc
LD = $(CROSS)-ld
OBJCOPY = $(CROSS)-objcopy

CFLAGS = -mcpu=cortex-m4 -mthumb -nostdlib -g

all: firmware.bin

firmware.elf: start.o lab1.o
	$(CC) $(CFLAGS) -T lscript.ld -o $@ $^

start.o: start.S
	$(CC) $(CFLAGS) -c start.S

lab1.o: lab1.S
	$(CC) $(CFLAGS) -c lab1.S

firmware.bin: firmware.elf
	$(OBJCOPY) -O binary $< $@

qemu:
	qemu-system-arm -M stm32vldiscovery -kernel firmware.elf -S -gdb tcp::1234 -nographic

clean:
	rm -f *.o *.elf *.bin
