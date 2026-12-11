.model small
.stack 100h
.data

.code
main proc
    
    mov ax , @data
    mov ds , ax
    
    mov al ,27
    mov bl ,3
    mov ah,0
    div bl
    
    mov dl ,al
    add dl ,30h
    mov ah ,02h
    int 21h
    
    ;mov ah,4ch
    ;int 21h
    
    main endp
end main
    