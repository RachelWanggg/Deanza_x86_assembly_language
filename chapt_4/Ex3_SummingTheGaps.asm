; Exercise 3: Summing the gaps between array elements

.386
.model flat,stdcall
.stack 4096
ExitProcess proto,dwExitCode:dword

.data
dwarray dword  0,2,5,9,10
count EQU (LENGTHOF dwarray)

.code
main proc
	mov	ecx,count - 1
	mov esi,0
	mov edx,0			; the sum

L2:
	mov  eax,dwarray[esi+4]
	sub  eax,dwarray[esi]
	add  edx,eax
	add  esi,4
	loop L2

	invoke ExitProcess,0
main endp
end main