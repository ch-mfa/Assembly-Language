                    .model small
                    .stack 100h
                    .data
                    .code
                    main proc
                        mov ax,@data
                        mov ds,ax
                        
                        mov cx,10
                        mov bl,1
                        mov al,0
                        
                        loop_sum:
                            add al,bl
                            inc bl
                            
                            loop loop_sum
                             
                             
                        mov ah,0
                            mov bh,10
                            div bh
                            
                           
                            mov bh,ah
                            mov bl,al
                            
                            mov dl,bl
                            add dl,30h
                            mov ah,02h
                            int 21h
                            
                            mov dl,bh
                            add dl,30h
                            mov ah,02h
                            int 21h
                            
                            mov ah,4ch
                            int 21h
                           
                           
                           main endp
                    end main