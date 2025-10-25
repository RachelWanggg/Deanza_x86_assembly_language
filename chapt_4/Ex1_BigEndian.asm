; Exercise 1: Convert a doubleword from Big Endian order to Little Endian

.386
.model flat,stdcall
.stack 4096
ExitProcess proto,dwExitCode:dword

.data
bigEndian byte 12h,34h,56h,78h
littleEndian dword ?

.code
main proc
	mov  ah,byte ptr bigEndian				; high byte
	mov  al,byte ptr bigEndian+1			; 2nd byte
	mov  word ptr littleEndian+2,ax			; high word
	mov  ah,byte ptr bigEndian+2			; 3rd byte
	mov  al,byte ptr bigEndian+3			; 4th byte	
	mov  word ptr littleEndian,ax			; low word

	invoke ExitProcess,0
main endp
end main