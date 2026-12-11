.model samll
.stack 100h
.data

num  db 123     ; db mean 8 bit size and this is the 
num1 db 20      ;Direct Memory Adress
result db ?

.code
main proc
    
    mov ax,@data
    mov ds,ax
           
    mov al,num
    mov bl,num1
    add al,bl
    mov result,al
     
    mov bl,10 
    mov ah,0 
    div bl                      ;al=14 and ah=3
    
    mov bh,ah                   ;ah value mov in bh=3  
     
    mov ah,0
    div bl                      ;bl=10 and al=14 so again devide and reminder 4 stor in in ah and 1 in al 
    mov ch,ah                   ;ah vlaue move in ch
    
    
    mov dl,al
    add dl,30h 
    mov ah,02h
    int 21h 
    
    mov dl,ch
    add dl,30h 
    mov ch,02h
    int 21h
           
    mov dl,bh
    add dl,30h 
    mov bh,02h
    int 21h
    
    mov ah,4ch
    int 21h
    main endp
end main