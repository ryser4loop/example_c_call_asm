CC := gcc
ASC := nasm
LD := ld

ARCH := $(shell uname -m)

ifeq ($(ARCH), x86_64)
	can_build := yes
	ELF := elf64
	CFLAGS := -m64
	LDFLAGS := -m elf_x86_64
	ASMS := test64.asm
endif

ifeq ($(ARCH), i386)
	can_build := yes
	ELF := elf
	CFLAGS := -m32
	LDFLAGS := -m elf_i386
	ASMS := test.asm
endif

all: checkarch test

asm.o: test.asm test64.asm
	$(ASC) -f $(ELF) -o asm.o $(ASMS)

c_lang.o: test.c
	$(CC) $(CFLAGS) -c -o c_lang.o test.c

test: asm.o c_lang.o
	$(LD) $(LDFLAGS) -o test c_lang.o asm.o -entry main -z noexecstack
	@size $(CURDIR)/test

checkarch:
ifneq ($(can_build), yes)
	@echo Unsupported target! exit.
	@exit 1
endif

run: test
	@$(CURDIR)/test

clean:
	rm -f *.o test

.PHONY: all clean checkarch
