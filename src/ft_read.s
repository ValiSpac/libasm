BITS 64
section .text
    global ft_read

ft_read:
    mov rax, 0
    syscall
    cmp rax, 0
    jle error
    ret

error:
    mov rax, -1
    ret
