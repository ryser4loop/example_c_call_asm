global hello

section .data
	str: db "Hello,World", 0xA
	strLen: equ $-str

section .text
hello:
	mov eax, 4 ;syscall_write()
	mov ebx, 1 ;STDOUT
	mov ecx, str
	mov edx, strLen ;the length of str
	int 0x80 ; equal 80h

	mov eax, 1 ; syscall_exit()
	mov ebx, 0
	int 0x80 ; equal 80h
