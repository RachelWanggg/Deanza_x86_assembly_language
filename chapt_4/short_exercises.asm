; Solutions to Chapter 4 Review Questions

.386
.model flat,stdcall
.stack 4096
ExitProcess proto,dwExitCode:dword

; ********* Short-Answer Questions ************

.code
main proc

; Exercise 1
.data
one word 8002h
two word 4321h
.code
	mov edx,21348041h
	movsx edx,one		; (a) FFFF8002h
	movsx edx,two		; (b) 00004321h

; Exercise 2
	mov eax,1002FFFFh
	inc	ax				; EAX = 10020000h
	
; Exercise 3
	mov eax,30020000h
	dec ax				; EAX = 3002FFFFh

; Exercise 4
	mov eax,1002FFFFh
	neg ax				; EAX = 10020001h

; Exercise 5
	mov	al,1
	add	al,3			; PF = 0 (odd)

; Exercise 6
	mov eax,5
	sub eax,6			; EAX = -1, SF = 1

; Exercise 7
	mov	al,-1
	add	al,130			; OV = 0, result is outside signed byte range

; Exercise 8
.data
dVal dword ?
.code
	mov	 dVal,12345678h
	mov ax,3
	mov WORD PTR dVal+1,ax
	mov eax,dVal			; EAX = 12000378

; Exercise 9
	mov	 dVal,12345678h
	mov  ax,WORD PTR dVal+1
	add  ax,3
	mov  WORD PTR dVal,ax
	mov  eax,dVal			; EAX = 12343459
	
; ****** ALGORITHM WORKBENCH *******

; Exercise 1: Write sequence of MOV instructions that will exchange the 
; upper and lower words in a doubleword variable named three.
.data
three dword 12345678h
.code
	mov ax, word ptr three+2
	mov dx, word ptr three
	mov word ptr three,ax
	mov word ptr three+2,dx
	
; Exercise 2: Using the XCHG instruction no more than three times, 
; reorder the values in four 8-bit registers from the
; order A,B,C,D to the order B,C,D,A.

	mov al,0Ah
	mov bl,0Bh
	mov cl,0Ch
	mov dl,0Dh
	xchg al,bl
	xchg bl,cl
	xchg cl,dl

; Exercise 3: Determine if AL has even or odd parity.
	mov	al,01110101b
	add al,0			; PF = 0		(odd parity)

; Exercise 4: Set the overflow flag by adding two negative integers.
	mov	al,-128
	add	al,-1

; Exercise 5: Write two instructions that set the Zero, Carry, and Overflow flags.
	mov	al,80h
	add	al,80h

; Exercise 6: Set the Carry flag using subtraction
	mov	al,1
	sub	al,2

; Exercise 7: Implement the following arithmetic expression:
;			  EAX = -val2 + 7 - val3 + val1
; Write down the  value of EAX after each instruction.
.data
val1 SDWORD 8
val2 SDWORD -15
val3 SDWORD 20
.code
	; -val2 + 7
	mov	eax,val2			; EAX = -15
	neg	eax					; EAX = +15
	add	eax,7				; EAX =  22
	; - val3
	sub	eax,val3			; EAX = 2
	; + val1
	add	eax,val1			; EAX = 10

; Exercise 8: Write a loop that iterates through a doubleword 
; array and calculates the sum of its elements using a scale factor 
; with indexed addressing.

.data
myArray dword 10h,20h,30h,40h,50h,60h
count = LENGTHOF myArray
; sum is 150h
.code
	mov	 esi,0
	mov	 eax,0
	mov  ecx,count

L1:	add	 eax,myArray[esi * TYPE myArray]
	inc	 esi
	loop L1

	invoke ExitProcess,0
main endp
end main