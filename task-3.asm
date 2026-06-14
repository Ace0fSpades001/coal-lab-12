;Muhammad Umair Ahmed
;24-ce-n-022
;Task-03

.model small
.stack 100h
.data
source db 'Computer$'
dest db 9 dup(?)

.code
main proc

    mov ax,@data
    mov ds,ax
    mov es,ax

    lea si,source
    lea di,dest

    mov cx,9
    cld
    rep movsb

    mov ah,09h
    lea dx,dest
    int 21h

    mov ah,4Ch
    int 21h

main endp
end main