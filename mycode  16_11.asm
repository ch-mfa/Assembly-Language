                                            .model small
                                            .stack 100
                                            .data 
                                            
                                                 mess1 db 'A Grade $'
                                                 mess2 db 'B Grade $'
                                                 mess3 db 'C Grade $'
                                                 mess4 db 'D Grade $' 
                                             
                                            .code
                                            main proc
                                                
                                                mov ax,@data
                                                mov ds,ax
                                                
                                                mov al,59
                                                
                                                cmp al,80
                                                jge A_Grade
                                                
                                                
                                                cmp al,70
                                                jge B_Grade
                                                
                                                cmp al,60
                                                jge C_Grade
                                                
                                                jle D_Grade
                                                 
                                                A_Grade:
                                                    lea dx,mess1
                                                    mov ah,09h
                                                    int 21h
                                                    
                                                  jmp end 
                                                B_Grade:
                                                   
                                                    lea dx,mess2
                                                    mov ah,09h
                                                    int 21h
                                                  jmp end 
                                                C_Grade:
                                                   
                                                   lea dx,mess3
                                                   mov ah,09h
                                                   int 21h
                                                  jmp end 
                                                   
                                                D_Grade:
                                                   
                                                   lea dx,mess4
                                                   mov ah,09h
                                                   int 21h
                                                  jmp end
                                                        
                                                end:
                                                    mov ah,30h  
                                                    int 21h  
                                                    
                                                main endp
                                            end main 
                                            
                                            
                                            
                                            