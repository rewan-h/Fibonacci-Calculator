section .text
global fib
fib:
    mov r8, 1 ; Initialize values to F(0) = 0, F(1) = 1
    mov rbx, 1

    push r10
    rdtsc

    shl rdx, 32
    or rax, rdx
    mov r10, rax

.fib_loop:
    add r8, rbx
    xchg r8, rbx ; Swap R8 and RBX so the values don't accumulate in R8

    dec rcx
    cmp rcx, 0
    jg .fib_loop
    rdtsc

    shl rdx, 32
    or rax, rdx
    sub rax, r10
    pop r10

    ret