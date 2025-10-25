; Exercise 8: Shifting an Array (64-bit version)

Comment !
	Using a loop and indexed addressing, write code that rotates the members 
	of a 32-bit integer array forward one position. The value at the end of 
	the array must wrap around to the first position. For example, the array 
	[10,20,30,40] would be transformed into [40,10,20,30].
!

ExitProcess proto

.data
array dword 10h,20h,30h,40h
arraySize = 4

.code
main proc
	mov  rdi,3
	mov  rsi,2

	mov  eax,array[rdi*4]		; save last value
	mov  ecx,3
L1:
	mov  edx,array[rsi*4]
	mov  array[rdi*4],edx
	dec  rsi
	dec	 rdi
	loop L1

	mov  array[rdi*4],eax		; store saved value in first position

	mov   ecx,0			; assign a process return code
	call  ExitProcess	; terminate the program
main endp
end
