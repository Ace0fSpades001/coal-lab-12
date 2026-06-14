;Muhammad Umair Ahmed
;24-ce-n-022
;Task-01

.model small
.stack 100h
.data
str1 db 'HELLO$'
str2 db 'HELLO$'
msg1 db 'Strings are Equal$'
msg2 db 'Strings are Not Equal$'

.code
main proc

    mov ax,@data
    mov ds,ax

    lea si,str1
    lea di,str2

check:
    mov al,[si]
    mov bl,[di]

    cmp al,bl
    jne notequal

    cmp al,'$'
    je equal

    inc si
    inc di
    jmp check

equal:
    lea dx,msg1
    mov ah,09h
    int 21h
    jmp exit

notequal:
    lea dx,msg2
    mov ah,09h
    int 21h

exit:
    mov ah,4Ch
    int 21h

main endp
end main