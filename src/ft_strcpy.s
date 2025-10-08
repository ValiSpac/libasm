BITS 64
section .text
    global ft_strcpy

;rdi dest
;rsi src
ft_strcpy:
    xor rcx,rcx
    jmp .loop
.loop:
    mov al, byte[rsi + rcx] ;move first char in al
    cmp al,0 ; compar != 0
    jz .exit
    mov [rdi + rcx], al; rdi[rcx] = al
    inc rcx ; increment counter
    jmp .loop

.exit:
    mov al, 0; null terminator
    mov [rdi + rcx], al
    mov rax, rdi; rax return of function
    ret

