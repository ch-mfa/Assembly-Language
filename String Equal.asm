                                        .model small
                                        .stack 100h
                                        .data
                                            str1 db 'Pakistan$'
                                            str2 db 'Pakistan$'
                                            
                                            message1 db 'Equal$'
                                            message2 db 'Not Equal$'
                                                                                        
                                        .code
                                        main proc 
                                            
                                            mov ax,@data
                                            mov ds,ax
                                            mov es,ax
                                            
                                            lea si,str1
                                            lea di,str2
                                            mov cx,8
                                             
                                            cld 
                                            repe  cmpsb
                                            
                                            jne not_Equal
                                            
                                            Equal:
                                                mov dx, offset message1
                                                mov ah,09h
                                                int 21h
                                                jmp exit
                                                
                                                
                                            not_Equal:
                                            
                                                mov dx, offset message2
                                                mov ah,09h
                                                int 21h
                                                
                                            
                                            
                                                
                                            exit:
                                                mov ah,4ch
                                                int 21h
                                           
                                           main endp
                                        end main