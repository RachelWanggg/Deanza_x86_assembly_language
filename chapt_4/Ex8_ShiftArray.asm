; Exercise 8: Shifting an Array

Comment !
	Using a loop and indexed addressing, write code that rotates the members 
	of a 32-bit integer array forward one position. The value at the end of 
	the array must wrap around to the first position. For example, the array 
	[10,20,30,40] would be transformed into [40,10,20,30].
!

.386
.model flat,stdcall
.stack 4096
ExitProcess proto,dwExitCode:dword

.data
array dword 10h,20h,30h,40h
arraySize = 4

.code
main proc
	mov  edi,3
	mov  esi,2

	mov  eax,array[edi*4]		; save last value
	mov  ecx,3
L1:
	mov  edx,array[esi*4]
	mov  array[edi*4],edx
	dec  esi
	dec	 edi
	loop L1

	mov  array[edi*4],eax		; store saved value in first position

	INVOKE  ExitProcess, 0
main endp
end main

