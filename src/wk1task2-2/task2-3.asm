%include "asm_io.inc"

; directives above

segment .data
    number_prompt  db "Please enter start of range to add (The first element starts at 0) ", 0
    number_prompt2  db "Please enter end of range to add (This element will also be included)", 0
    small  db "Too Small", 0
    large  db "Too Large", 0
; DX directives

segment .bss
    sumUp resd 1
    a2 resd 100
    start resd 1
    end resd 1
; RESX Directives

segment .text
        global asm_main  
    asm_main: 
        ; instructions
        mov eax,0
        mov ebx,0 ; holds the address of the first element in the array
        mov ecx,1 ; holds the index of the current element in the array
        mov edx,0 ; holds the index of the element to stop at when checking a range

        pusha 

        jmp populate
    

    goToArray:
        mov eax , number_prompt
        call print_string

        call read_int
        cmp eax, 0
        jl tooSmall
        cmp eax , 100
        jg tooBig
        mov [start] , eax ; storess the valid starting range 

        mov eax , number_prompt2
        call print_string
        
        call read_int
        cmp eax, [start]
        jl tooSmall
        cmp eax , 100
        jg tooBig
        mov [end] , eax ; storess the valid starting range 

        mov ecx , [start]
        mov edx , [end]

        jmp sumArray

    tooSmall:
        mov eax , small
        call print_string
        jmp finished
    tooBig:
        mov eax, large
        call print_string
        jmp finished


    populate:
        cmp ecx, 101 ; BASE CASE compares the current index of the array to 100
        jz goToArray
        mov [a2+((ecx-1)*4)] , ecx ;places the index number into the element 
        inc ecx
        jmp populate


  

    sumArray:
        xor eax,eax
        cmp ecx, edx ; BASE CASE compares the current index of the array to 100
        jg finished ; if the zero flag is 1 it leaves the loop
        mov eax, [sumUp] ; moves the total to the eax
        add eax, [a2+ (ecx*4)] ; al[value inside ecx times by 4 to offset from last element]
        mov [sumUp] , eax ; stores the new total into the sumUp
        inc ecx ; increases the index to the next element

        jmp sumArray ; loops

    finished:
        mov eax,[sumUp]
        call print_int

        popa
        mov eax,0
        mov ebx,0
        mov ecx,0
        mov edx,0
        leave
        ret