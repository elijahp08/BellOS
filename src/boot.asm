;boot.asm
[ORG 0x7C00]

stack_region_setup:
cli
mov ax, 0x7C00
mov sp, ax
xor ax, ax
mov ss, ax
sti

check_A20_mode:
cli
mov ax, [0x7DFE]


print:
mov si, msg ; moves my string to be printed
cld

bios_print: 
lodsb
or al,al
jz hang ;Jump if the character in al is 0 ie the null termination
mov ah,0x0E
mov bh, 0
int 0x10
jmp bios_print

hang:
jmp hang


msg: db 'Lo, and Behold!', 13, 10, 0 ; message, 13 is curser to end of line, 10 is newline, 0 is null terminator

fill_sector:
times 510-($-$$) db 0 ; fills out disk with empty bytes
dw 0xAA55 ;end of boot sector signature