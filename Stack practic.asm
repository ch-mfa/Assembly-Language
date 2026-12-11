                                .model small
                                .stack 100h
                                .data
                                .code
                                main proc
                                    mov ax,@data
                                    mov ds,ax
                                    
                                    
                                    mov ax, 1
                                    mov bx, 2
                                    
                                    push ax
                                    push bx
                                    
                                    pop Ax ;   1 to 255 in Al and other ah
                                    pop Bx                                 
                                    
                                    mov Dx,Ax
                                    mov Cx,bx
                                     
                                    mov dx,Dx
                                    add dx,30h
                                    mov ah,02h
                                    int 21h
                                    
                                    mov dx,' '
                                    mov ah,02h
                                    int 21h
                                    
                                    mov dx,Cx
                                    add dx,30h
                                    mov ah,02h
                                    int 21h
                                    
                                    main endp 
                                end main