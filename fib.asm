section .text
global fib
fib:
    mov rax, 1 ; Initialize values to F(0) = 0, F(1) = 1
    mov rbx, 1

.fib_loop:
    add rax, rbx
    xchg rax, rbx ; Swap RAX and RBX so the values don't accumulate in RAX

    dec rcx
    cmp rcx, 0
    jg .fib_loop
    ret