.global _rom_table
.global _rom_sizes
.global _num_roms
.global _rom1

.section .text

.align 2

_num_roms:
.long 3

_rom_table:
.long _rom1
.long _rom2
.long _rom3

_rom_sizes:
.long _rom2-_rom1
.long _rom3-_rom2
.long _rom_end-_rom3

.align 2
_rom1:
!.incbin "zelda.gb"
.align 2
_rom2:
.align 2
_rom3:
_rom_end:
