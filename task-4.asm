;Muhammad Umair Ahmed
;24-ce-n-022
;Task-04

include 'emu8086.inc'

.model small
.stack 100h
.data
str db 'ASSEMBLY$'

.code
main proc

    mov ax,@data
    mov ds,ax

    lea si,str
    mov cx,0

count:
    mov al,[si]

    cmp al,'$'
    je show

    inc cx
    inc si
    jmp count

show:
    mov ax,cx
    call print_num

    mov ah,4Ch
    int 21h

main endp

define_print_num
define_print_num_uns

end main