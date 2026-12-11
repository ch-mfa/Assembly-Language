                                            .model small
                                            .stack 100h
                                            .data
                                                str1 db 'zaid'
                                                msg1 db 'Character Found$'
                                                msg2 db 'Character Not Found$'
                                            
                                            .code
                                            main proc
                                            
                                                mov ax, @data
                                                mov ds, ax
                                                mov es, ax
                                            
                                                lea di, str1
                                                mov al, 'z'
                                                mov cx, 5
                                            
                                                cld
                                                repne scasb
                                            
                                                je found
                                                jmp not_found
                                            
                                            found:
                                                mov dx, offset msg1
                                                mov ah, 09h
                                                int 21h
                                                jmp finish
                                            
                                            not_found:
                                                mov dx, offset msg2
                                                mov ah, 09h
                                                int 21h
                                            
                                            finish:
                                                mov ah, 4Ch
                                                int 21h
                                            
                                            main endp
                                            end main