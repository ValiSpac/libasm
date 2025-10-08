BITS 64
section .text
    global ft_write

;rdi fd
;rsi *buf
;rdx count
ft_write:
    mov rax, 1
    syscall
    cmp rax, 0
    jl error
    ret

error:
    mov rax, -1
    ret
