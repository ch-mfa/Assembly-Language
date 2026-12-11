                                .model small
                                .stack 100h
                                .data
                                    mess1 db 'Positve$'
                                    mess2 db 'Negtive$'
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
                                    
                                    call Addnumber
                                    
                                    cmp Dx,'0'
                                    jge posi
                                    
                                    lea dx,mess2
                                    mov ah,09h
                                    int 21h
                                    
                                    
                                        
                                    jmp endfun
                                           
                                    posi:
                                        lea dx,mess1
                                        mov ah,09h
                                        int 21h
                                        
                                        jmp endfun
                                    
                                    endfun:
                                        mov ah,4ch
                                        int 21h
                                        
                                    main endp 
                               
                                
                                Addnumber proc 
                                
                                       add Ax,Bx
                                       
                                       mov Dx,Ax
                                       
                                       
                                       mov dx,Dx
                                       add dx,30h
                                       mov ah,02h
                                       int 21h
                                       
                                       mov dl,' '
                                       mov ah,02h
                                       int 21h
                                       
                                       ret
                                            
                                       
                               Addnumber endp 
                               end main 
                                
                                       
                                       