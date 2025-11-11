global hello

section .data
	str: db "Hello,World", 0xA
	strLen: equ $-str

section .text
hello:
	mov rax, 1 ;syscall_write()
	mov rdi, 1 ;STDOUT
	mov rsi, str
	mov rdx, strLen ;the length of str
	syscall ; equal 80h

	mov rax, 60 ; syscall_exit()
	mov rdi, 0
	syscall ; equal 80h
