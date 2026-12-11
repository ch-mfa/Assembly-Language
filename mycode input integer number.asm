.model small
.stack 100h

.data
    message1 db 'Enter Your Number: $'
    message2 db 0dh,0ah,'you number : $'
.code
mian proc
     
    mov ax,@data
    mov ds,ax
    
    lea dx,message1
    mov ah,09h
    int 21h
    
    mov ah,01h
    int 21h
    sub al,30h
    
    mov bl,al
    
    lea dx,message2
    mov ah,09h
    int 21h
    
    mov dl,bl
    add dl,30h
    mov ah,02h
    int 21h 
    
    mov ah,4Ch
    int 21h
      
    ;main endp
;end main