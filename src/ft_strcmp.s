BITS 64
section .text
    global ft_strcmp

;rdi s1
;rsi s2
ft_strcmp:
    xor rcx, rcx ; rcx =  0
.loop:
    mov al, byte[rdi + rcx]
    mov bl, byte[rsi + rcx]
    cmp al, bl
    jne .exit
    test al, al ; check null terminator
    je .exit
    test bl, bl
    je .exit
    inc rcx
    jmp .loop

.exit:
    movzx eax, al
    movzx ebx, bl
    sub eax, ebx
    ret
