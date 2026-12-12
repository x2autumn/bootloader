[BITS 16]
[ORG 0x7c00]

start:
    cli ; clear interrupts
    mov ax, 0x00
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7c00
    sti ; enable interrupts
    mov si, msg

print:
    lodsb ; loads byte at ds:si (segment:offset) to AL register and increments SI to move forward 
    cmp al, 0
    je done
    mov ah, 0x0E
    int 0x10
    jmp print

done:
    cli
    hlt ; stop furthur exec

msg: db 'YOSHII' , 0

times 510 - ($ - $$) db 0 ; fills the remaining bytes with 0

dw 0xAA55
