                        .model small
                        .stack 100h
                        .data
                        .code
                        main proc
                            mov ax,@data
                            mov ds,ax
                            
                            mov cx,10
                            mov al,'0'
                            
                            Apply_Loop:
                                inc al
                                mov dl,al
                                mov ah,02h
                                int 21h 
                                
                                cmp al,10
                                loope Apply_Loop
                            mov ah,4ch
                            int 21h
                           main endp
                        end main
                        
                        
                        
                         .model small
                        .stack 100h
                        .data
                        .code
                        main proc
                            mov ax,@data
                            mov ds,ax
                            
                            mov cx,10
                            mov al,'0'
                            
                            Apply_Loop:
                                inc al
                                mov dl,al
                                mov ah,02h
                                int 21h 
                                
                                cmp al,'9'
                                loopne Apply_Loop
                            mov ah,4ch
                            int 21h
                           main endp
                        end main
                        
                        