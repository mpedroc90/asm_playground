Dosseg

.Model Small

.Stack 100h
.Data
 	string1  dw 512  Dup('$'); cadena vacia
	msgAuthor db "Autores: Pedro Carlos Martinez Romanes",10,13
			  db "         Viviana Hernandez Amaram     ",10,13,10,13,'$'
			 
			  
	
	msgFirst db "Entre la cadena la primera cadena: ",'$'
	msgSecond db "Entre la cadena la segunda cadena: ",'$'
	msgJoinString db "La cadena concatenada es: ",'$'
	msgAmountChar db "La cantidad de caracteres es: ",'$'
	msgShowTime db "La hora es: ",'$'
	msgShowDate db "La fecha es: ",'$'
	space db  10,13

	time db 8 dup('0') ; almacenar la hora
    
	Date db 10 dup('0')  
	
	handle dw 0;
	msgAmountOfChar db 4 dup(' ')
	char db 0 	
	amountChar dw 0
	
	
	path db  'D:\fichero.txt',0
ShowString macro string 
	push ax
	push dx 
		mov ah,09H
		lea dx , string 
		int 21h
		
	pop dx
	pop ax
endm

Return macro 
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
 
InChar macro char
	push ax
	mov ah,01
	int 21H
	mov char,al 
	pop ax
endm	
 
.Code
	mov ax,@data
	mov ds,ax
	call clearscr
	ShowString msgAuthor
	ShowString msgFirst
	
	;Entrar la primera cadena 
	mov bx , offset string1
	mov cx ,512d
    Do:
		InChar char
    	cmp char,13d
    	je endofmacro
	    cmp char,27d ; Tecla Escape
		je endofmacro
   		mov al, char
		mov [bx], al
		inc bx
		inc amountChar
	loop Do
    endofmacro:
	   
    ;Mostrar Entre la Second cadena 
	Return ; cambiar de linea
		
	ShowString msgSecond

	mov cx ,512d
	Do1:
		InChar char
	   	cmp char,13d
	   	je endofmacro1
			cmp char,27d ; Tecla Escape
		je endofmacro1
			mov al, char
			mov [bx], al
			inc bx
			inc amountChar
		loop Do1
        endofmacro1:		
     ; finalizar la cadena
	 mov [bx], '$'
	 
	 ;mostrar la cadena
	 Return 
	 
	
	ShowString 	msgJoinString
    ShowString string1
	
	Return 
	
	ShowString msgAmountChar
	mov bx,10
	mov si,0
	mov ax, amountChar
	call escribir_numero
	
	mov msgAmountOfChar[4],'$'
	ShowString msgAmountOfChar
	
 MOV AH,02h                    ;Parámetros para la hora
 INT 1AH

 lea bx,time[2]
 
 xor ax,ax
 mov al,ch  
 call saveDate
 mov time[2],':' 
 
 lea bx,time[5]
 xor ax,ax
 mov al,cl  
 call  saveDate

mov time[5],':' 
xor ax,ax	
mov al,dh
lea bx,time[8]
call  saveDate

mov time[8],'$'
Return

ShowString msgShowTime
ShowString time 
; read Date
mov ah,04
int 1Ah


 lea bx,Date[2]
 xor ax,ax
 mov al,dl 
 call saveDate
 mov Date[2],'-' 
 
lea bx,Date[5]
xor ax,ax
mov al,dh 
call saveDate
mov Date[5],'-' 


lea bx,Date[8]
xor ax,ax
mov al,ch 
call saveDate


lea bx,Date[10]
xor ax,ax
mov al,cl
call saveDate 
mov Date[10],'$'


 return
 ShowString msgShowDate 
 ShowString Date 

;save in the file
mov ah,3ch
lea dx,path
mov cx, 0
int 21h

mov handle, ax
 

; save joining string in file
 mov ah,40h
 lea dx,msgJoinString
 mov bx,handle
 mov cx,26
 int 21h

 mov ah,40h
 lea dx,string1
 mov bx,handle
 mov cx,amountChar
 int 21h
 
; save the lenght of string in file

 
  mov ah,40h
  lea dx,space
  mov bx,handle
  mov cx,2
  int 21h
 
  mov ah,40h
  lea dx,msgAmountChar
  mov bx,handle
  mov cx,30
  int 21h 


 
  mov ah,40h
  lea dx,msgAmountOfChar
  mov bx,handle
  mov cx,3
  int 21h
  
 
  mov ah,40h
  lea dx,space
  mov bx,handle
  mov cx,2
  int 21h
 
 
  mov ah,40h
  lea dx,msgShowTime
  mov bx,handle
  mov cx,12
  int 21h

  mov ah,40h
  lea dx,time
  mov bx,handle
  mov cx,8
  int 21h
  
  mov ah,40h
  lea dx,space
  mov bx,handle
  mov cx,2
  int 21h
  
  mov ah,40h
  lea dx,msgShowDate
  mov bx,handle
  mov cx,13
  int 21h

  mov ah,40h
  lea dx,Date
  mov bx,handle
  mov cx,10
  int 21h
  
  

  mov ah,3eh
  mov bx,handle
  int 21h

mov ah,01
int 21H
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
	
	mov msgAmountOfChar[si],dl
	inc si
	;int 21h

	pop dx
	pop ax
	ret
escribir_numero ENDP




saveDate Proc near

 push dx
 push bx 
 push ax
  	mov si,16 
 bucle:
	sub dx,dx
	div si
	add dl,'0'
	dec bx
	mov byte ptr [bx],dl
	or ax,ax
jnz bucle
	
	
pop ax
pop bx
pop dx
ret 
saveDate Endp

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