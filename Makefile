ASM   := nasm
QEMU  := qemu-system-i386
BOOT  := build/boot.bin

.PHONY: all run clean

all: $(BOOT)

$(BOOT): src/boot.asm
	mkdir -p $(dir $@)
	$(ASM) -f bin $< -o $@

run: $(BOOT)
	$(QEMU) -drive format=raw,file=$<

clean:
	rm -f $(BOOT)