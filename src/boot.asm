[BITS 16]
[ORG 0x7C00]

start:
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00
    sti

    mov si, msg
    mov ah, 0x0E        ; BIOS teletype output

.print:
    lodsb               ; AL = [DS:SI], SI++
    test al, al         ; faster/smaller than cmp al, 0
    jz .halt
    int 0x10
    jmp .print

.halt:
    cli
.hang:
    hlt                 ; re-halt if an NMI/wake event returns
    jmp .hang

msg: db "YOSHII", 0

times 510 - ($ - $$) db 0
dw 0xAA55
