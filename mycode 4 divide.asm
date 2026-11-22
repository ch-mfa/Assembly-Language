.model small
.stack 100h
.data

.code
main proc
    
    mov ax , @data
    mov ds , ax
    
    mov al ,27
    mov bl ,16
    add al,bl
            
    mov bl,10
    mov ah,0
    div bl                      ;7 goes to al and raminder goes o ah    
      
    mov bh,ah
      
    mov dl ,al
    add dl ,30h    
    mov ah ,02h
    int 21h     
      
    
    mov dl ,bh
    add dl ,30h
    mov bh ,02h
    int 21h
    
    
    mov ah,4ch
    int 21h
    
    main endp
end main
    