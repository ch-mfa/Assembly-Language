.model small
.stack 100h
.data 

A db 2
B db 3
C db 12
D db 4

.code
main proc
    
    mov ax,@data
    mov ds,ax
    
    mov al,A
    mov bl,B
    mul bl           ;al=6
    
    mov bl,al        ;bl=6   
    
    mov al,C         ;al=C=10
    mov dl,D
    div dl           ;al=2
    
    
    
    sub bl,al         
    
    
    mov dl,bl
    add dl,30h
    mov ah,02h
    int 21h
    
    main endp
end main