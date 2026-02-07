

clearscr    	MACRO     		;limpia pantalla 
push cx
push dx
push bx
push ax
	mov cx, 0000h
	mov dx, 1979h
	mov bh, 07h
	mov ax, 0600h
	int 10h
	mov dx,0000h
	mov bh, 00h
	mov ah, 02h
	int 10h
pop ax
pop bx
pop dx
pop cx
	ENDM


;Created By Pedro Carlos , Lena Liz, Ana Lourdes, Gustabo info 2 UPR

DOSSEG

.model small 
.STACK 100H
.DATA
 TIME DD 0H                 ;Memoria para HORA como doble palabra
 DATE DD 0H                 ; Memoria para FECHA como doble palabra
 cadena db 3 dup('0')
 segundos db 3 dup('0')
minutos db 3 dup('0')
 numero dw 23456d
seg1 db 0
.CODE
MOV ax,@data
mov ds,ax

;subrutina recursiva para mostrar un número por pantalla

again :

wait1:
 MOV AH,02h                    ;Parámetros para la hora
 INT 1AH
 cmp seg1,dh
je wait1
clearscr

mov al,ch


mov seg1,dh
        
	mov bx,2    ;desplz sobre la cadena
	mov si,16   ;base

	bucle:
		sub dx,dx
		div si
		add dl,'0'
		dec bx
		mov byte ptr cadena[bx],dl
		or ax,ax
	jnz bucle
	mov byte ptr cadena[2],'$'

	;mostrar la cadena creada

	mov dx,OFFSET cadena
	mov ah,9
	int 21h



mov ah, 02h
mov dl , ':'
int 21h



        xor ax,ax
	mov al,cl
        
	mov bx,2    ;desplz sobre la cadena
	mov si,16   ;base

	bucle1:
		sub dx,dx
		div si
		add dl,'0'
		dec bx
		mov byte ptr minutos[bx],dl
		or ax,ax
		jnz bucle1
	mov byte ptr minutos[2],'$'

	;mostrar la cadena creada
	mov dx,OFFSET minutos
	mov ah,9
	int 21h


 




mov ah, 02h
mov dl , ':'
int 21h


	xor ax,ax	

	mov al,seg1
        
	mov bx,2    ;desplz sobre la cadena
	mov si,16   ;base

	bucle2:
		sub dx,dx
		div si
		add dl,'0'
		dec bx
		mov byte ptr segundos[bx],dl
		or ax,ax
		jnz bucle2
	mov byte ptr segundos[2],'$'

        ;mostrar la cadena creada
	mov dx,OFFSET segundos
	mov ah,9
	int 21h

 mov ah,02
mov dl,10
int 21h

jmp again 
mov ah ,4ch
int 21h


END

     
