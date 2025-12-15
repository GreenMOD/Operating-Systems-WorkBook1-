%include "asm_io.inc"

; directives above

segment .data
    integer1 dd 15
    integer2 dd 6
; DX directives

segment .bss
    result resd 1
; RESX Directives

segment .text
        global asm_main  
    asm_main: 
        ; instructions

        pusha 

        mov eax,[integer1]
        add eax,[integer2]
        mov [result],eax
        call print_int

        popa
        mov eax,0
        leave
        ret