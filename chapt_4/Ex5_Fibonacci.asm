; Exercise 5: Caclulate the first seven Fibonacci numbers.

.386
.model flat,stdcall
.stack 4096
ExitProcess proto,dwExitCode:dword
.data
fibArray DWORD 7 DUP(0)

.code
main proc
	mov  ebx,0
	mov  edx,1				; store the first Fib value
	mov  fibArray,edx

	; prepare to loop
	mov  ecx,6				; loop counter for 6 more values
	mov  esi,4				; array index for 3rd Fib value
   
L1:
	mov	 eax,ebx				; eax = ebx
	add	 eax,edx				; eax = eax + edx
	mov  fibArray[esi],eax		; store the Fib value
	mov	 ebx,edx				; prepare for next iteration
	mov	 edx,eax
	add	 esi,4
	Loop  L1

	invoke	ExitProcess,0
main endp
end main