section .data
    byte_value db 0x2A
    word_value dw 0x1234
    dword_value dd 0x12345678
    qword_value dq 0x1122334455667788
    first_number dq 125
    second_number dq 8
    signed_number dq -37
    
    MULTIPLIER equ 3
section .bss
    byte_bss   resq 1
    word_bss   resq 1
    dword_bss  resq 1
    qword_bss  resq 1
    first_bss  resq 1
    second_bss resq 1
    
    addition resq 1
    subtraction resq 1
    multiplication resq 1
    quotient resq 1 
    remainder resq 1
    signed_result resq 1   
section .text
    global main

main:
    movzx rax, byte [byte_value]
    movzx rbx, word [word_value]
    mov ecx, [dword_value]
    mov rdx, [qword_value]
    mov r8, [first_number]
    mov r9, [second_number]
    
    mov [byte_bss], rax
    mov [word_bss], rbx
    mov [dword_bss], ecx
    mov [qword_bss], rdx
    mov [first_bss], r8
    mov [second_bss], r9
    
    mov rax, [first_number]
    mov rbx, [second_number]
    add rax, rbx
    mov [addition], rax
    
    mov rax, [first_number]
    mov rbx, [second_number]
    sub rax, rbx
    mov [subtraction], rax
    
    mov rax, [first_number]
    mov rbx, [second_number]
    imul rax, rbx
    mov [multiplication], rax
    
    mov rax, [first_number]
    mov rbx, [second_number]
    xor rdx, rdx
    div rbx
    mov [quotient], rax
    mov [remainder], rdx
    
    mov rax, [signed_number]
    mov rbx, [second_number]
    add rax, rbx
    mov [signed_result], rax
    
    ret