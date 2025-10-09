section .rodata
msg1 db "########################", 10
len1 equ $ - msg1
msg2 db "      READ FILE", 10
len2 equ $ - msg2
msg_input db "Enter filename to read: "
len_msg_input equ $ - msg_input
error_msg db "Not found", 10
len_error_msg equ $ - error_msg


section .bss
    buffer resb 64
    filebuf resb 1024

section .text
    global _start

_start:
    ; print banner
    mov rax, 1
    mov rdi, 1
    mov rsi, msg1
    mov rdx, len1
    syscall

    mov rax, 1
    mov rdi, 1
    mov rsi, msg2
    mov rdx, len2
    syscall

    mov rax, 1
    mov rdi, 1
    mov rsi, msg1
    mov rdx, len1
    syscall

    ; print prompt
    mov rax, 1
    mov rdi, 1
    mov rsi, msg_input
    mov rdx, len_msg_input
    syscall

    ; enter filename to read
    mov rax, 0
    mov rdi, 0
    mov rsi, buffer
    mov rdx, 64
    syscall
    mov rcx, rax
    
    ; remove \n
    mov rbx, buffer
remove_newline:
    cmp byte [rbx], 10
    je set_zero
    cmp byte [rbx], 0
    je done_trim
    inc rbx
    jmp remove_newline
set_zero:
    mov byte [rbx], 0

done_trim:
    ; open file
    mov rax, 2
    mov rdi, buffer
    mov rsi, 0
    syscall
    cmp rax, 0
    js error
    mov r13, rax

    ; read file
    mov rax, 0
    mov rdi, r13
    mov rsi, filebuf
    mov rdx, 1024
    syscall
    mov r12, rax

    ;stdout
    mov rax, 1
    mov rdi, 1
    mov rsi, filebuf
    mov rdx, r12
    syscall

    jmp exit
    

error:
    mov rax, 1 
    mov rdi, 1
    mov rsi, error_msg
    mov rdx, len_error_msg
    syscall

    jmp exit

exit:
    mov rax, 60
    xor rdi, rdi
    syscall