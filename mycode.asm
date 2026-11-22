.model small
.stack 100h
.data

message1 db 'hello, World.', 13, 10, '$'
message2 db 'My name is Faizan Ali.$',     
message3 db 'I am a student of BSAI. ', 13, 10, '$'
newline db 13, 10, '$' 

.code
main proc 
    
    mov ax, @data
    mov ds, ax
    
    mov ah, 09h
    lea dx, message1
    int 21h;
    
    mov ah, 09h
    lea dx, message2
    int 21h;
    
    mov ah, 09h
    lea dx, newline
    int 21h          
               
    mov ah, 09h
    lea dx, message3
    int 21h;
    
    mov ah, 4ch
    int 21h
    main endp
end main                    