# SPDX-License-Identifier: GPL-2.0
# Suspend firmware for the AR100 of the A133, as a header for TF-A.
# UBOOT_DIR: U-Boot tree with the A133 DRAM driver, CROSS_COMPILE: OpenRISC compiler
CC := $(CROSS_COMPILE)gcc
MACH := $(UBOOT_DIR)/arch/arm/mach-sunxi
CFLAGS := -DPRODUCTION -Os -std=gnu11 -ffreestanding -nostdlib -msoft-mul -msoft-div -ffunction-sections \
	  -Wl,--gc-sections -Wall -Wno-unused-function -Wno-unused-variable \
	  -Iinc -I$(UBOOT_DIR)/arch/arm/include/asm/arch-sunxi -I$(MACH)

sunxi_ar100_fw.h: fw.bin check mkheader.py
	python3 mkheader.py fw.bin $@

fw.elf: crt0.S main.c link.ld
	$(CC) $(CFLAGS) crt0.S main.c $(MACH)/dram_timings/a133_lpddr4.c -T link.ld -o $@ -lgcc

fw.bin: fw.elf
	$(CROSS_COMPILE)objcopy -O binary $< $@

# Some instructions don't work on the AR100, l.muli for one: only allow those that were tested.
check: fw.elf insns.txt
	@bad=$$($(CROSS_COMPILE)objdump -d fw.elf | grep -oE '\bl\.[a-z]+' | sort -u | grep -vxFf insns.txt); \
	 [ -z "$$bad" ] || { echo "instructions not known to work on the AR100: $$bad"; exit 1; }

.PHONY: check
