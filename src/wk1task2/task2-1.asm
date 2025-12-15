%include "asm_io.inc"

; directives above

segment .data
    prompt  db "Please enter your name ", 0
    number_prompt  db "Please enter number between 50 and 100 ", 0
    small  db "Too Small", 0
    large  db "Too Large", 0
    name db 100 dup(0)
; DX directives

segment .bss
; RESX Directives

segment .text
        global asm_main  
    asm_main: 
        enter 0, 0
        pusha 
        mov ecx,0 ; index for storing characters

        mov  eax,prompt ; Moves the address of the prompt string into the EAX
        call print_string ; prints the value at the address stored in the EAX 

        
read_string:
    call read_char ; reads the first letter
    cmp eax , 10 ;checks if at the end of the word specifically enter
    jz parse_string

    cmp eax , '0' ;checks if at the end of the word specifically if the number zero is at the end and null terminating
    jz parse_string
    
    cmp eax , 13 ;checks if at the end of the word specifically if there is a new line
    jz parse_string

    mov [name + ecx] , al
    inc ecx ;increments the ecx and there for moves along the memory
    jmp read_string
    

parse_string:

    mov byte [name + ecx], 0 ; adds a 0 at the end to null terminate the string

    mov eax, name
    call print_string

    mov eax , number_prompt
    call print_string

    call read_int
    cmp al, 50
    jb tooSmall
    cmp al , 100
    ja tooBig
    mov ecx, 0
    mov edx , eax
    jmp doLoop

tooSmall:
    mov eax , small
    call print_string
    jmp finished
tooBig:
    mov eax, large
    call print_string
    jmp finished
doLoop:
     
    cmp ecx, edx
    jz finished

    mov eax , name
    call print_string
    inc ecx
    jmp doLoop 

finished: 
        popa
        mov eax, 0
        mov ecx, 0 
        leave
        ret

