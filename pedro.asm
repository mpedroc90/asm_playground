
.286

.Model Small

.Stack 200h
.Data 
        msgPresentacion1 db 10,13,"             Proyecto de Arquitectura de Maquina         ",'$'
		msgPresentacion2 db 10,13,"Integrantes : Mariela Otano Silva y Leidy Mariam Ferrer Cruz",'$'
		msgCaracter db 10,13,10,13,"Entre un caracter por teclado :",'$'
		msgSalir    db 10,13,"Presione la tecla Esc para salir:",'$'        
		
		cadena           db 6 dup(0)
		time           	 db 8 dup('0')
		seg1             db 0h
		charcadena       db 1 DUP ('0')
		char1            db 1
        char2            db '*'
		
		coordx           db 10h
        coordy           db 05h
		
        buffer      db 'd:\HorayFecha.txt',0
        
		handle      dw 0h
		
		puntero     dw 0h
		puntero1     dw 0h
		aux    db 0h
		
		
		; Empezar con los números cadena
			primeraLinea db 76 dup(' ')
			segundaLinea db 76 dup(' ')
			terceraLinea db 76 dup(' ')
			cuartaLinea  db 76 dup(' ')
			quintaLinea  db 76 dup(' ')
			sextaLinea   db 76 dup(' ')
			septimaLinea db 76 dup(' ')
		;terminar con lo numeros
punto db "   ",'$'
	  db "   ",'$'
	  db " * ",'$'
      db "   ",'$'
      db " * ",'$'
	  db "   ",'$'
      db "   ",'$'
		
cero db "   ***** ",'$'
	 db "   *   * ",'$'
	 db "   *   * ",'$'
     db "   *   * ",'$'
     db "   *   * ",'$'
	 db "   *   * ",'$'
     db "   ***** ",'$'
	 
		
 uno db "       * ",'$'
  	 db "     * * ",'$'
 	 db "    *  * ",'$'
	 db "       * ",'$'
	 db "       * ",'$'
	 db "       * ",'$'
	 db "       * ",'$'

dos  db "   ***** ",'$'
	 db "       * ",'$'
	 db "       * ",'$'
	 db "   ***** ",'$'
     db "   *     ",'$'
	 db "   *     ",'$'
     db "   ***** ",'$'

tres db "   ***** ",'$'
     db "       * ",'$'
     db "       * ",'$'
     db "   ***** ",'$'
     db "       * ",'$'
     db "       * ",'$'
     db "   ***** ",'$'

cuatro db "   *   * ",'$'
       db "   *   * ",'$'
       db "   *   * ",'$'
       db "   ***** ",'$'
       db "       * ",'$'
       db "       * ",'$'
       db "       * ",'$'
	   
cinco  db "   ***** ",'$'
       db "   *     ",'$'
       db "   *     ",'$'
       db "   ***** ",'$'
       db "       * ",'$'
       db "       * ",'$'
       db "   ***** ",'$'

seis db "   ***** ",'$'
     db "   *     ",'$'
     db "   *     ",'$'
     db "   ***** ",'$'
     db "   *   * ",'$'
     db "   *   * ",'$'
     db "   ***** ",'$'

siete db "  *****  ",'$'
      db "      *  ",'$'
      db "      *  ",'$'
      db "      *  ",'$'
      db "      *  ",'$'
      db "      *  ",'$'
      db "      *  ",'$'

ocho db "  *****  ",'$'
     db "  *   *  ",'$'
     db "  *   *  ",'$'
     db "  *****  ",'$'
     db "  *   *  ",'$'
     db "  *   *  ",'$'
     db "  *****  ",'$'

nueve db "  *****  ",'$'
      db "  *   *  ",'$'
      db "  *   *  ",'$'
      db "  *****  ",'$'
      db "      *  ",'$'
      db "      *  ",'$'
      db "  *****  ",'$'			  
	
.Code
        mov ax,@data
		mov ds,ax		
		call clearscr	
		;muestra presentacion 
		lea dx,msgPresentacion1
        mov ah,09
		int 21h
		
		lea dx,msgPresentacion2
	    mov ah,09
		int 21h
		
		
		mov ah,3ch   ; crear un fichero
        lea dx,buffer ; estable la posicion deonbde guardar el fichero
        mov cx,0
        int 21h
        mov handle,ax ; puntero al fichero 

		
        
		
Inicio: 
		mov ah,09
		lea dx,msgCaracter ; mensaje entre caracter por teclado
		int 21h
		
		mov ah,01 ; captura el caracter y lo alaceena en al
		int 21h	  
		mov char1,al
	
		mov ah,02
		mov dl,10d	; canmbia de linea
		int 21h
		mov dl,13d
		int 21h
	call clearscr	
; las hora 
	 ;empieza el codigo para obtener la hora

	    mov ah, 02
		int 1AH
; -----------------------------------------------------------------------------------------------------------
; almacena la hora temporamente
mov al,ch  ;'ch'  tiene almacenado las horas y se pasan a  'al' 
mov seg1,dh ; 'dh' almacena los segundos		
mov si,16; base	
mov bx,2		
call hora


xor ax,ax
mov al,cl  ; 'cl' obtiene los minutos
mov bx,4    ;desplazamiento sobre la cadena
mov si,16   ;base
mov bx,4		
call hora


xor ax,ax	
mov al,seg1
mov bx,6    ;desplz sobre la cadena
mov si,16   ;base
call hora


call saveFile

		
; fin hora almacenada en cadena	
	mov si , 0	
	mov cx ,7
	mov bx,offset cero
	
	
	call return
;=---------------------------------------------------------------------------------------------------
; el kilo imprimir en Pantalla
	printLine:
	push si
		 mov puntero1, si ; salvar el valor de la linea
		 call showLine
	call return
	pop si	
	inc si 
	loop printLine
	
;---------------------------------------------------------------------------------------------	
;-
	mov ah,09
    lea dx,msgSalir
    int 21h

	mov ah,01
    int 21h	
	cmp al,27d

	jne Inicio
		
		xor bx,bx
		mov ah,3eh
		mov bx, handle
		int 21h
		mov ah,4ch
		int 21h
		 
		
		
color  MACRO atributo		;limpia pantalla y fija el color de fondo y del caracter
	pusha
	mov cx, 0000h
	mov dx, 1c79h
	mov bh, char1
	mov ax, 0700h
	int 10h
	popa
ENDM

mensaje Macro msg, coorx, coory
mov ax, 1300h
mov bh, 00
mov bl, 24h
mov cx, 31d
mov dl, coorx
mov dh, coory
lea bp, msg
int 10h
endm

cambiaChar Proc near
     mov cx,31d
modificar:
     mov al, [si]
     cmp al,char2
     jne ciclo
     mov al, char1
     mov [si],al
ciclo:
     inc si
     loop modificar
     ret
cambiaChar  endp

showCadena Proc near 
push ax
push cx
push dx
;mov cx,9


do:
	
	push bx
	push cx
	push ax
		mov ah,09
		mov al,' '
		mov bl,char1
		mov bh,0
		mov cx,1
		int 10h
	pop ax
	pop cx
	pop bx
	
	
	mov ah,02
	mov al,[bx + si]

	; mostrar caracter
	
	
	cmp al, ' '
	jne change
		mov al,' '
	jmp a
	change :
		mov al,char1
   a:
	mov dl,al
    int 21h
	inc coordx
	inc si
	loop do
pop dx 
pop cx
pop ax
ret
showCadena endp						

showLine proc near

push cx
push si
push ax
xor ax, ax ;; pongo ax en 0
	mov si,0 ; 
	mov cx, 6
	does:
		call seleccionarNumero	
		
		inc si 
	loop does
pop ax
pop si
pop cx
ret 
showline endp 


seleccionarNumero proc near
push bx
;---------------------------Establece el numero que se pintara en pantalla
       cmp cadena[si],0
		jne one
		   mov bx,offset cero
		jmp fin
		
		one: 
		cmp cadena[si],1
		jne two 
		   mov bx,offset uno
		jmp fin
		
		two:
		cmp cadena[si],2
		jne three 
		   mov bx,offset dos
		jmp fin
		
	    three:
		cmp cadena[si],3
		jne four
		   mov bx,offset tres
		jmp fin
		
		four:
		cmp cadena[si],4
		jne fife
		   mov bx,offset cuatro
		jmp fin

		fife:
		cmp cadena[si],5
		jne six 
		   mov bx,offset cinco
		jmp fin
		
		six:
		cmp cadena[si],6
		jne seven 
		   mov bx,offset seis
		jmp fin
		
		seven:
		cmp cadena[si],7
		jne eight
		   mov bx,offset siete
		jmp fin
		
		eight:
		cmp cadena[si],8
		jne nine
		   mov bx,offset ocho
		jmp fin
		
		nine:
		cmp cadena[si],9
		jne fin
		mov bx,offset nueve

	fin:
	
	push cx
	
	mov puntero,si
	
	
	
	mov si,puntero1
    mov ax,10 ; para saber en cual fila de la matriz estamos 
	mul si 	  ; multiplico para buscar la fila 
	mov si,ax
	mov cx,9
	call showCadena
	mov si,puntero
	
	cmp puntero ,5
	je dont
	
	and si,001b
	
	
	jz dont
		mov si,puntero1
		mov bx, offset punto
		mov cx,3
		mov ax,4 ; para saber en cual fila de la matriz estamos 
		mul si 	 ; multiplico para buscar la fila 
		mov si,ax
		call showCadena
	dont:
	mov si,puntero
	pop cx
pop bx	
ret
seleccionarNumero endp



hora proc near
bucle:
	
		sub dx,dx
		div si
		dec bx
		mov byte ptr cadena[bx],dl
		
		or ax,ax; poner la bandera a cero
jnz bucle
ret
hora endp


clearscr    Proc   		;limpia pantalla 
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
ret
clearscr 	endp

return Proc 

   mov ah , 02 
   mov dl,10d
   int 21h
    mov ah , 02 
   mov dl,13d
   int 21h
   ret
endp

saveFile Proc Near
push cx
push dx
push bx
push ax
push si

mov cx , 6
mov bx,offset time
mov si,0
readtime:
	xor ax,ax
	add al,cadena[si]
	add ax,'0'
	mov [bx],ax
	 
	push si
	cmp si, 5 
	je dont1
		test si,1
		jz dont1
		inc bx
		mov [bx],':'
	dont1:
	pop si	
	inc bx 	
	inc si
loop readtime 
;mov al,'$'

mov [bx],' '
inc bx
;mov [bx],13d
;mov [bx],al

 mov ah,40h
 lea dx,time
 mov bx,handle
 mov cx,11d
 int 21h
pop si
pop ax
pop bx
pop dx
pop cx

ret
endp
	
	end	
	
	
	