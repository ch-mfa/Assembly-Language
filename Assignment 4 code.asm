.model small
.stack 100h
.data
    num1 dw 25
    num2 dw 40
    maxval dw ?

.code
main proc
    mov ax, @data
    mov ds, ax

    ; pass parameters via stack
    push num1           ; [bp + 6]
    push num2           ; [bp + 4]
    call comparemax     ; return value will be in ax

    mov maxval, ax      ; store the greater number

    mov ah, 4ch
    int 21h
main endp

; procedure to find the greater of two numbers
comparemax proc
    push bp             ; save old base pointer
    mov bp, sp          ; set new base pointer

    mov ax, [bp + 6]    ; load num1 into ax
    cmp ax, [bp + 4]    ; compare num1 with num2
    jge done            ; if num1 >= num2, ax already has the greater number
    mov ax, [bp + 4]    ; otherwise, move num2 into ax

done:
    pop bp              ; restore old base pointer
    ret 4               ; return and pop 4 bytes (parameters) from stack
comparemax endp

end main