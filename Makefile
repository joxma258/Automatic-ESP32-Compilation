# Makefile for ESP32 project

CC = xtensa-esp32-elf-gcc
LD = xtensa-esp32-elf-ld
OBJCOPY = xtensa-esp32-elf-objcopy

CFLAGS = -g -O2 -Werror -Wall
LDFLAGS = -T linker/linker.ld

SRCS = src/main.c startup/startup.c
OBJS = $(SRCS:.c=.o)
TARGET = build/firmware.elf
BIN = build/firmware.bin

.PHONY: all clean

all: $(BIN)

$(BIN): $(TARGET)
	@mkdir -p build
	$(OBJCOPY) -O binary $< $@
	@echo "Binary created: $@"

$(TARGET): $(OBJS)
	@mkdir -p build
	$(LD) $(LDFLAGS) -o $@ $^
	@echo "Firmware created: $@"

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -rf $(OBJS) $(TARGET) $(BIN) build/
	@echo "Clean complete"