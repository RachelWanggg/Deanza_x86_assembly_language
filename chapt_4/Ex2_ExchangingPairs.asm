; Exercise 2: Exchanging Pairs of Array values

.386
.model flat,stdcall
.stack 4096
ExitProcess proto,dwExitCode:dword

.data
array DWORD 1,2,3,4,5,6,7,8,9,10,11,12

.code
main PROC
	; point to the first two array elements
	mov	esi,0								; beginning of array
	mov	ecx,LENGTHOF array / 2				; loop (N / 2) times

	; The loop swaps adjacent array elements, gradually
	; moving towards the last pair.
L1:
	; exchange array[esi] with array[edi], using indexed addressing.
	
	mov  eax,array[esi]
	xchg eax,array[esi+4]
	mov	array[esi],eax
	
	add	esi,TYPE array*2			; pointer moves forward
	loop	L1
	
	invoke	ExitProcess,0
main endp
end main