          .model small
          .stack 100h
          .data
          
            message1   db ' Single $'
            message2   db ' Double$'
            message3   db ' Three $'
            
          .code
          main proc
            
            mov ax,@data
            mov ds,ax
             
            mov al,1
            add al,100
            
            cmp al,99
            jg three_Values
            
            cmp al,9
            jg doube_value   
            
            ;mov bl, al
            
            single:
             
                lea dx,message1
                mov ah,09
                int 21h
                
                mov dl,bl
                add dl,30h
                mov ah,02h
                int 21h 
               
               jmp end
            
            doube_value:  
            
            
                mov bl,10
                mov ah,0
                div bl
                
                mov bh,ah
                mov cl,al
            
                lea dx,message2
                mov ah,09
                int 21h
                
                mov dl,bh
                add dl,30h
                mov ah,02h
                int 21h
                
                mov dl,cl
                add dl,30h
                mov ah,02h
                int 21h 
                
                jmp end
                
            three_Values: 
            
                mov bl,10
                mov ah,0
                div bl
                
                mov bh,ah
                mov ah,0
                div bl
                
                mov ch,ah
                  
                mov bl,al
                
                lea dx,message3
                mov ah,09
                int 21h 
                
                mov dl,bl
                add dl,30h
                mov ah,02h
                int 21h
                       
                mov dl,ch
                add dl,30h
                mov ah,02h
                int 21h
                
                mov dl,bh
                add dl,30h
                mov ah,02h
                int 21h
                
                jmp end
                 
             end:
                mov ah, 4ch
                int 21h
                
            main endp
          end main  
          