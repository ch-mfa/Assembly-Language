.model small
.stack 100h

.data
    titleMsg   db 13,10, '=== PASSWORD SHIELD ===',13,10,'$'
    promptMsg  db 'Enter password (max 30 characters): $'
    newLine    db 13,10,'$'

    weakMsg    db 13,10,'Result: WEAK password.',13,10,'$'
    weakTip    db 'Tip: Make your password longer and use different characters.',13,10,'$'

    mediumMsg  db 13,10,'Result: MEDIUM strength password.',13,10,'$'
    mediumTip db 'Tip: Make your password at least 12 characters long.',13,10,'$'

    strongMsg  db 13,10,'Result: STRONG password.',13,10,'$'
    safeTip    db 'Tip: Use a different password for each account.',13,10,'$'

    password   db 30 dup(0)
    passwordLen db 0

.code
main proc
    mov ax, @data
    mov ds, ax

    ; Display title and prompt
    mov dx, offset titleMsg
    mov ah, 09h
    int 21h

    mov dx, offset promptMsg
    mov ah, 09h
    int 21h

    ; Password input: Display * instead of typed characters
read_char:
    mov ah, 08h
    int 21h

    cmp al, 13             ; Check for Enter key
    je input_done

    cmp al, 8              ; Check for Backspace key
    je handle_backspace

    cmp passwordLen, 30
    jae read_char          ; Ignore extra input after 30 characters

    ; Store character in password array
    mov si, offset password
    xor cx, cx
    mov cl, passwordLen
    add si, cx
    mov [si], al
    inc passwordLen

    ; Display * on the screen
    mov dl, '*'
    mov ah, 02h
    int 21h
    jmp read_char

handle_backspace:
    cmp passwordLen, 0
    je read_char

    dec passwordLen

    ; Erase the last * from the screen
    mov dl, 8
    mov ah, 02h
    int 21h

    mov dl, ' '
    mov ah, 02h
    int 21h

    mov dl, 8
    mov ah, 02h
    int 21h
    jmp read_char

input_done:
    mov dx, offset newLine
    mov ah, 09h
    int 21h

    ; BL = Bitmask of character categories
    ; BH = Number of different categories found

    xor bx, bx

    mov cl, passwordLen
    xor ch, ch
    mov si, offset password

check_next_character:
    jcxz analysis_done

    mov al, [si]

    ; Check uppercase letters: A-Z
    cmp al, 'A'
    jb check_lowercase
    cmp al, 'Z'
    ja check_lowercase
    test bl, 01h
    jnz next_character
    or bl, 01h
    inc bh
    jmp next_character

check_lowercase:
    ; Check lowercase letters: a-z
    cmp al, 'a'
    jb check_digit
    cmp al, 'z'
    ja check_digit
    test bl, 02h
    jnz next_character
    or bl, 02h
    inc bh
    jmp next_character

check_digit:
    ; Check digits: 0-9
    cmp al, '0'
    jb check_special
    cmp al, '9'
    ja check_special
    test bl, 04h
    jnz next_character
    or bl, 04h
    inc bh
    jmp next_character

check_special:
    ; Treat all remaining characters as special characters
    test bl, 08h
    jnz next_character
    or bl, 08h
    inc bh

next_character:
    inc si
    loop check_next_character

analysis_done:
    ; Strong: At least 12 characters and 3 or more categories
    mov al, passwordLen
    cmp al, 12
    jb check_medium
    cmp bh, 3
    jae show_strong

check_medium:
    ; Medium: At least 8 characters and 2 or more categories
    mov al, passwordLen
    cmp al, 8
    jb show_weak
    cmp bh, 2
    jae show_medium

show_weak:
    mov dx, offset weakMsg
    mov ah, 09h
    int 21h

    mov dx, offset weakTip
    mov ah, 09h
    int 21h
    jmp program_exit

show_medium:
    mov dx, offset mediumMsg
    mov ah, 09h
    int 21h

    mov dx, offset mediumTip
    mov ah, 09h
    int 21h
    jmp program_exit

show_strong:
    mov dx, offset strongMsg
    mov ah, 09h
    int 21h

    mov dx, offset safeTip
    mov ah, 09h
    int 21h

program_exit:
    mov ax, 4C00h
    int 21h

main endp
end main