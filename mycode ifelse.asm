.model small
.stack 100h
.data
    num1 db 5          ; Pehla number = 5
    num2 db 5          ; Doosra number = 5
    message1 db 'double$'
    message2 db 'three$'
    message3 db 'singke$'
    
.code
main proc
    mov ax, @data
    mov ds, ax

    mov al, num1        ; AL = num1
    mov bl, num2        ; BL = num2

    cmp al, bl          ; Compare karo AL aur BL ko
    jne ElseBlock       ; Agar equal NAHI hain (AL != BL), toh ElseBlock par jump karo

IfBlock:
    lea dx message1       ; Agar equal hain (num1 == num2)  
    mov ah 09
    int 21h
    jmp EndIf           ; ElseBlock ko skip kar do

ElseBlock:
    print 'Not Equal'   ; Agar equal nahi hain

EndIf:
    mov ax, 4c00h       ; Program khatam karne ke liye
    int 21h
main endp
end main