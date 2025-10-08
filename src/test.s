section .data
    msg db "Hello World!", 10
    len equ $ - msg

section .text
    global _start
_start:
    ; write(1, str, len)
    mov rax, 1          ; sys_write
    mov rdi, 1          ; fd = stdout
    mov rsi, msg        ; pointer to string
    mov rdx, len        ; length
    syscall

    ; exit(0)
    mov rax, 60         ; sys_exit
    xor rdi, rdi        ; status = 0
    syscall
