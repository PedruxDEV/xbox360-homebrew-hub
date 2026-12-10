ifeq ($(strip $(DEVKITXENON)),)
DEVKITXENON := /usr/local/xenon
endif
include $(DEVKITXENON)/rules

TARGET := liberty
CFLAGS := -O2 -Wall -I$(DEVKITXENON)/usr/include
LDFLAGS := -L$(DEVKITXENON)/usr/lib -lxenon -lm

all: $(TARGET).elf32

$(TARGET).elf: main.o
	$(CC) main.o $(LDFLAGS) -o $@

$(TARGET).elf32: $(TARGET).elf
	$(DEVKITXENON)/bin/xenon-objcopy -O elf32-powerpc $< $@

main.o: main.c
	$(CC) $(CFLAGS) -c main.c -o $@

clean:
	rm -f *.o *.elf *.elf32
