; Exercise 6: Reverse an Array

.386
.model flat,stdcall
.stack 4096
ExitProcess proto,dwExitCode:dword

.data
array DWORD 1,5,6,8,0Ah,1Bh,1Eh,22h,2Ah,32h

.code
main PROC
	; point to the first and last array elements
	mov	esi,0								; beginning of array
	mov	edi,SIZEOF array - TYPE array		; end of array
	mov	ecx,LENGTHOF array / 2				; loop (N / 2) times

	; The loop swaps array elements from both ends, gradually
	; moving towards the center element.	
L1:
	; exchange array[esi] with array[edi], using indexed addressing.
	
	mov  eax,array[esi]
	xchg eax,array[edi]
	mov	array[esi],eax
	
	add	esi,TYPE array			; first pointer moves forward
	sub	edi,TYPE array			; second pointer backs up
	loop	L1
	
	invoke	ExitProcess,0
main endp
end main