                        .model small
                        .stack 100h
                        .data
                        
                         string1 db 'Pakistan$'
                         string2 db 8 dup'$'
                        
                        .code
                        main proc 
                            mov ax,@data
                            mov ds,ax
                            mov es,ax
                            
                            lea si,string1
                            lea di,string2
                            
                            mov cx,9
                            cld
                            rep movsb                                                                   
                            
                            ;jmp First_String
                            ;jmp Second_string
                            
                            
                            lea dx,string1
                            mov ah,09h
                            int 21h
                            
                            
                            mov dl,10
                            mov ah,02h
                            int 21h
                            
                            mov dl,13
                            mov ah,02h
                            int 21h
                            
                                
                            lea dx,string2
                            mov ah,09h
                            int 21h
                                 
                            mov ah,4ch
                            int 21h
 
                             main endp 
                        end main