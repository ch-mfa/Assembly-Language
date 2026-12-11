                                            .model small
                                            .stack 100h
                                            .data
                                                mess1 db 'Press 1 to add , Press 2 to Sub and Press 3 Mul $'
                                                mess2 db 0ah,0dh, 'Your Number is $'
                                                mess3 db 0ah,0dh,'Sum of Two Number = $' 
                                                mess4 db 0ah,0dh,'Sub of two number = $'
                                                mess5 db 0ah,0dh,'mul of Two number = $'
                                            .code
                                            main proc
                                                mov ax,@data
                                                mov ds,ax
                                                
                                                lea dx,mess1
                                                mov ah,09h
                                                int 21h
                                                
                                                mov ah,01h
                                                int 21h
                                                sub al,30h
                                                
                                                mov bl,al
                                                
                                                lea dx,mess2
                                                mov ah,09h
                                                int 21h
                                                
                                                mov dl,bl
                                                add dl,30h
                                                mov ah,02h
                                                int 21h
                                                
                                                cmp bl,1
                                                je add_Number
                                                
                                                cmp bl,2
                                                je sub_Number
                                                
                                                cmp bl,3
                                                je Mul_Number
                                                
                                                jmp end
                                                add_Number: 
                                                
                                                    mov al,3
                                                    mov cl,4
                                                    add al,cl
                                                    
                                                    mov bl,al
                                                    
                                                    lea dx,mess3
                                                    mov ah,09h
                                                    int 21h
                                                    
                                                    mov dl,bl
                                                    add dl,30h
                                                    mov ah,02h
                                                    int 21h
                                                    
                                                    jmp end
                                                    
                                                sub_Number:
                                                
                                                    mov al,4
                                                    mov cl,3
                                                    sub al,cl
                                                    
                                                    mov bl,al
                                                    
                                                    lea dx,mess4
                                                    mov ah,09h
                                                    int 21h
                                                    
                                                    mov dl,bl
                                                    add dl,30h
                                                    mov ah,02h
                                                    int 21h
                                                    
                                                    jmp end
                                                    
                                                Mul_Number:
                                                
                                                    mov al,44
                                                    mov cl,4
                                                    mul cl
                                                    mov bl,0
                                                    mov bl,al
                                                    lea dx,mess5
                                                    mov ah,09h
                                                    int 21h
                                                    
                                                    cmp bl,99
                                                    ja three_Values
                                                    
                                                    cmp bl,9
                                                    ja doube_value   
                                                    
                                                    ja single
                                                    
                                                    single: 
                                                        
                                                        
                                                        mov dl,bl
                                                        add dl,30h
                                                        mov ah,02h
                                                        int 21h 
                                                       
                                                       jmp end
                                                    
                                                    doube_value:
                                                        mov al,bl
                                                        mov bl,10
                                                        mov ah,0
                                                        div bl          
                                                        
                                                        mov cl,al       
                                                        mov bh,ah       
                                                        
                                                        mov dl,cl       
                                                        add dl,30h
                                                        mov ah,02h
                                                        int 21h
                                                        
                                                        mov dl,bh       
                                                        add dl,30h
                                                        mov ah,02h
                                                        int 21h  
                                                        
                                                        jmp end
                                                    three_Values:  
                                                    
                                                        mov al,bl         
                                                        mov bl,10
                                                        mov ah,0
                                                        div bl
                                                        
                                                        mov bh,ah
                                                        mov ah,0
                                                        div bl
                                                        
                                                        mov ch,ah
                                                        mov bl,al
                                                        
                                                        mov dl,bl
                                                        add dl,30h
                                                        mov ah,02h
                                                        int 21h
                                                               
                                                        mov dl,ch
                                                        add dl,30h
                                                        mov ah,02h
                                                        int 21h 
                                                        
                                                        mov dh,bh
                                                        mov dl,dh
                                                        
                                                        add dl,30h
                                                        mov ah,02h
                                                        int 21h
                                                        
                                                        jmp end
                                                     
                                                    
                                                end:
                                                    mov ah,4ch  
                                                    int 21h  
                                                    
                                                main endp
                                            end main
                                            
                                            
                                            
                                            
                                            
                                            