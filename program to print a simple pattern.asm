.model small
.stack 100h

.data

.code
main proc
    mov cx, 1
    mov bx, 5

row_loop:
    push cx

column_loop:
    mov ah, 2
    mov dl, '*'
    int 21h

    mov ah, 2
    mov dl, ' '
    int 21h

    loop column_loop

    mov ah, 2
    mov dl, 0Ah
    int 21h
    mov dl, 0Dh
    int 21h

    pop cx
    inc cx
    dec bx
    jnz row_loop

    mov ah, 4Ch
    int 21h
main endp
end main