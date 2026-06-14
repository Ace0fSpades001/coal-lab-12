;Muhammad Umair Ahmed
;24-ce-n-022
;Task-02

.model small
.stack 100h
.data
str1 db 'Hello '
str2 db 'World$'

.code
main proc

    mov ax,@data
    mov ds,ax
    mov es,ax

    lea di,str1+6
    lea si,str2

    mov cx,6
    cld
    rep movsb

    mov ah,09h
    lea dx,str1
    int 21h

    mov ah,4Ch
    int 21h

main endp
end main