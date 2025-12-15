%include "asm_io.inc"

; directives above

segment .data
a1 dd 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100
; DX directives

segment .bss
    sumUp resd 1
; RESX Directives

segment .text
        global asm_main  
    asm_main: 
        ; instructions
        mov eax,0
        mov ebx,a1 ; holds the address of the first element in the array
        mov ecx,0 ; holds the index of the current element in the array

        pusha 
        jmp sumArray

    sumArray:
        xor eax,eax
        cmp ecx, 100 ; BASE CASE compares the current index of the array to 100
        jz finished ; if the zero flag is 1 it leaves the loop
        mov eax, [sumUp] ; moves the total to the eax
        add eax, [a1+ (ecx*4)] ; al[value inside ecx times by 4 to offset from last element]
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
        leave
        ret