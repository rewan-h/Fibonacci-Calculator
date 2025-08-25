@echo OFF
nasm -f win64 fib.asm -o fib.obj
gcc fib.obj main.c -o test.exe
test.exe