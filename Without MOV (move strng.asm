                                                .model small
                                                .stack 100h
                                                .data 
                                                 
                                                    str2 db 'zain$' 
                                                    str1 db 5 dup('$') 
                                                    
                                                .code
                                                main proc
                                                    
                                                    mov ax,@data
                                                    mov ds,ax
                                                    mov es,ax
                                                
                                                    lea si,str2    
                                                    lea di,str1   
                                                    cld
                                                    
                                                copy:
                                                
                                                    lodsb          
                                                    stosb           
                                                    cmp al,'$'
                                                    jne copy        
                                                
                                                    
                                                    lea dx,str1
                                                    mov ah,09h
                                                    int 21h
                                                      
                                                    lea dx,str2
                                                    mov ah,09h
                                                    int 21h
                                                
                                                exit:
                                                    mov ah,4ch
                                                    int 21h
                                                main endp
                                                end main