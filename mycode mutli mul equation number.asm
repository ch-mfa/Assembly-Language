.model small
.stack 100h
.data 

A db 5
B db 6
C db 8
D db 4

.code
main proc
    
    mov ax,@data
    mov ds,ax
    
    mov al,B
    mov bl,C
    mul bl        ;al=48    B*C=B
    
    mov cl,A
    add al,cl     ;al=53    B+A=B
    
    mov dl,D
    sub al,dl     ;al=50    B-D=b 
    
    mov ah,0
    mov bl,10
    div bl        ;al=5 , ah=0
    
    mov bh,ah     ;bh=0
    
    mov dl,al     ; Display al
    add dl,30h
    mov ah,02h
    int 21h
    
    mov dl,bh     ; Display ah
    add dl,30h
    mov ah,02h
    int 21h
    
    main endp
end main