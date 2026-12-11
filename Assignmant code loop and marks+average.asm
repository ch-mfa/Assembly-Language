.model small
.stack 100h

.data
    marks   dw 20, 25, 30, 35, 40
    count   dw 5
    
    sum     dw 0
    avg     dw 0
    
    msg1    db 'sum of marks: $'
    msg2    db 0dh, 0ah, 'average marks: $'

.code
main proc
    mov ax, @data
    mov ds, ax

    ; array processing
    lea si, marks           
    mov cx, count           
    mov ax, 0               

sum_loop:
    add ax, [si]            
    add si, 2               
    loop sum_loop

    mov sum, ax             

    ; calculate average = sum / 5
    mov dx, 0
    mov bx, count
    div bx                  
    mov avg, ax             

    ; display sum
    lea dx, msg1
    mov ah, 09h
    int 21h

    mov ax, sum
    call print_num          

    ; display average
    lea dx, msg2
    mov ah, 09h
    int 21h

    mov ax, avg
    call print_num          

    ; exit
    mov ah, 4ch
    int 21h
main endp

; subroutine to print multi-digit numbers
print_num proc
    mov cx, 0
    mov bx, 10
convert:
    mov dx, 0
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne convert

print_loop:
    pop dx
    add dl, '0'
    mov ah, 02h
    int 21h
    loop print_loop
    ret
print_num endp

end main