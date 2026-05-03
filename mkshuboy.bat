m68k-elf-as -m68000 --register-prefix-optional -o m68k_crt0.o m68k_crt0.s
m68k-elf-ld -Tmd.ld --oformat binary -o m68k_crt0.bin m68k_crt0.o
m68k-elf-as -m68000 --register-prefix-optional -o m68k_crt1.o m68k_crt1.s
m68k-elf-ld -Tmd.ld --oformat binary -o m68k_crt1.bin m68k_crt1.o

sh-elf-as -o sh2_crt0.o sh2_crt0.s
sh-elf-as -o roms.o roms.s
sh-elf-as -o cpu.o cpu.s
sh-elf-as -o memory.o memory.s
sh-elf-as --defsym PPU_USE_LINEBUFFER=1 -o ppu.o ppu.s
sh-elf-as -o gui.o gui.s
sh-elf-as --defsym SLAVE_SYNC_LEVEL=2 -o slave.o slave.s
sh-elf-as -o event.o event.s
sh-elf-as -o shuboy.o shuboy.s
sh-elf-ld -T 32x.ld -Map shuboy.map -e _start --oformat binary -o shuboy.32x sh2_crt0.o shuboy.o cpu.o memory.o ppu.o gui.o slave.o event.o roms.o
dir shuboy.32x  