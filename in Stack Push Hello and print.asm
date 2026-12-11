                                            .model small
                                            .stack 100h
                                            .data
                                            
                                                str db 'hello$'     
                                            
                                            .code
                                            main proc
                                                mov ax, @data
                                                mov ds, ax
                                            
                                                lea si, str        
                                                mov cx, 5   
                                                
                                            push_loop:
                                            
                                                mov al, [si]      
                                                mov ah, 0          
                                                push ax            
                                                inc si             
                                                loop push_loop 
                                                mov cx, 5
                                                          
                                            pop_loop: 
                                            
                                                pop dx             
                                                mov ah, 02h        
                                                int 21h            
                                                loop pop_loop      
                                            
                                                mov ah, 4ch
                                                int 21h
                                                
                                            main endp
                                            end main