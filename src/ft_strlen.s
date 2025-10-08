BITS 64
section .text
    global ft_strlen

ft_strlen:
    xor rcx, rcx;
    jmp .loop
.loop:
    mov al, BYTE[rdi]
    cmp byte[rdi], 0
    jz .exit
    inc rcx
    inc rdi
    jmp .loop


.exit:
    mov rax, rcx
    ret
