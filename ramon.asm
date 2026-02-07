Dosseg

.Model Small

.Stack 100h  ; segmento de pila size de pila 


.Data  ; segemnto de dato delcaramos variables y macros 
 	
	msgAuthor db "Autores: Claudia Castillo Siles",10,13
			  db "         Gianela Valdes Montane",10,13,10,13,'$'
			 
	cadena dw 255 dup(' ')
	subcadena dw 255 dup(' ')		  
	
	msgCadena db "Entre la cadena: ",'$'
	msgSubCadena db "Entre La subCadena: ",'$'
	msgResult db "La cantidad  de subcadena  ",'$'
	
	cadenalength dw 0
	subcadenalength dw	 0
	
	number db 0 ; almacena el resultado del problema
	
	msgAmountOfChar db 4 dup('$')
	char db 0 	
	
ShowString macro string ; muestra una cadena 
	push ax
	push dx 
		mov ah,09H
		lea dx , string 
		int 21h
		
	pop dx
	pop ax
endm

Return macro ; salta de linea
	push ax
	push dx
	mov ah,02h
	mov dl,10d
	int 21h
	mov ah,02h
	mov dl,13d
	int 21h
	pop dx
	pop ax
endm
 
InChar macro char ; entrar un caracter
	push ax
	mov ah,01
	int 21H
	mov char,al 
	pop ax
endm	
 
.Code
	mov ax,@data
	mov ds,ax
	
	again :
	call clearscr ; limpiar la pantalla
	
	ShowString msgAuthor
	
	ShowString msgCadena
	
	; Entrar la Cadena
	mov cx ,500d
    xor ax,ax ; limpio ax
	mov bx, offset cadena 
	Do:
		InChar char
		cmp char,13d ; compara el caracter con enter
		
		je endINCadena ; si son iguales  salto ,
		mov al, char
		mov [bx], al;adicionar al el caracter -30h
		inc bx
		inc cadenalength
	loop Do
    endINCadena:
	Return ; 
	;Entrar Subcadena
	ShowString msgSubCadena
	; Entrar la Cadena
	xor cx,cx ; cx=0
	mov cx ,499 ; cx=499 
    xor ax,ax ; limpio ax
	lea bx,subcadena 
	Do1:
		InChar char
		cmp char,13d
		
		je endINSubCadena
		mov al, char
		mov [bx], al;adicionar al el caracter -30h
		inc bx
		inc subcadenalength
	loop Do1
    endINSubCadena:
	
	lea bx,cadena 
	
	
	mov cx, cadenalength
	Do3:
		push cx ; pongo a cx en puila por que debo modifcar lo en la anidacion
		push bx
			xor cx,cx
			lea si,subcadena
			mov cx,subcadenalength
			Do4:
			mov al,[si]
			mov ah,[bx]
			
				cmp al,ah
				jne break
				inc si
				inc bx
			loop Do4
			
			break:
			cmp cx,0
			jnz continue ; jump not zero 
			   	inc number	
			continue:
		pop bx	; saca de la pila 
		pop cx   ; 
		inc bx
	loop Do3
	call clearscr 
	ShowString msgResult
	
	
	xor ax,ax ; limpia ax
	mov al, number ; el numero que deseamos mostrar 
	mov bx, 10 ; numero en base decimal
	call escribir_numero; 
	
	   
    
	Return ; 

mov ah, 4ch
int 21h
	
escribir_numero PROC NEAR
	push ax
	push dx

	mov dl,al
        cmp ax,bx
	jb escribir_resto
	sub dx,dx
        div bx
	call escribir_numero

    escribir_resto:
	add dl,'0'
push ax
	mov ah,02h
	int 21h
pop ax	
;	mov msgAmountOfChar[si],dl
;	inc si
	;int 21h

	pop dx
	pop ax
	ret
escribir_numero ENDP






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
End 


; cx es uin registro general que se utiliza generalmente como controlador de ciclo 
; ax es un registro de proposito general quese utiliza como m acumulador 
