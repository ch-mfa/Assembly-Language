                .model small
                .stack 100h 
                
                .data
                
                .code
                main proc 
                    mov ax,@data
                    mov ds,ax
                    
                    mov cx ,9 
                    mov bl,1
                    
                    
                    top:  
                    
                        mov dl,bl
                        add dl,30h
                        mov ah,02h
                        int 21h
                        
                        inc bl 
                       loop top
                       
                       
                    
                    mov dl,'1' 
                    mov ah,02h
                    int 21h 
                    
                    mov dl,'0' 
                    mov ah,02h
                    int 21h  
                    
                    
                    mov ah,4ch
                    int 21h
                        
                     main endp
                end main