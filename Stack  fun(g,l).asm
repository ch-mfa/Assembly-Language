                                .model small
                                .stack 100h
                                .data
                                
                                    mess1 db 'Grater value is $'
                                    mess2 db 'Equal$'
                                
                                .code
                                main proc
                                    mov ax,@data
                                    mov ds,ax
                                    
                                    mov ax, 2
                                    mov bx, 2                                  
                                    
                                    push ax
                                    push bx
                                    
                                    pop Bx  
                                    pop Ax                                 
                                    
                                    
                                    cmp Bx,Ax
                                    jg Grater
                                    jl Less 
                                    jmp Equal
                                    
                                    Equal:
                                    
                                        lea dx,mess2
                                        mov ah,09h
                                        int 21h
                                        jmp endfun
                                        
                                    Grater:
                                     
                                        push Bx
                                        lea dx,mess1
                                        mov ah,09h
                                        int 21h
                                        
                                        pop dx
                                        add dx,30h
                                        mov ah,02h
                                        int 21h
                                        
                                        jmp endfun
                                    
                                    Less:  
                                    
                                        push Ax
                                        lea dx,mess1
                                        mov ah,09h
                                        int 21h
                                        
                                        pop dx
                                        add dx,30h
                                        mov ah,02h
                                        int 21h 
                                        
                                        jmp endfun
                                          
                                    endfun:
                                        mov ah,4ch
                                        int 21h
                                        
                                    main endp
                                       