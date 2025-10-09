section .rodata
    msg1 db "#####################", 10
    len1 equ $ - msg1
    msg2 db "     WRITE FILE", 10
    len2 equ $ - msg2
    input_msg db "Enter filename to Write: "
    input_msg_len equ $ - input_msg
    input1_msg db "Enter content to Write: "
    input1_msg_len equ $ - input1_msg
    succ_msg db "Write file successfully!", 10
    succ_msg_len equ $ - succ_msg
    error_msg db "Can't open file", 10
    error_msg_len equ $ - error_msg

section .bss
    buff resb 64
    content_buff resb 1024

section .text
    global _start

_start:
    mov rax, 1
    mov rdi, 1
    mov rsi, msg1
    mov rdx, len1
    syscall

    mov rax, 1
    mov rsi, msg2
    mov rdx, len2
    syscall

    mov rax, 1
    mov rsi, msg1
    mov rdx, len1
    syscall

    mov rax, 1
    mov rsi, input_msg
    mov rdx, input_msg_len
    syscall

    ; Enter file name to Write
    mov rax, 0
    mov rdi, 0
    mov rsi, buff
    mov rdx, 64
    syscall
    mov rcx, rax

    ; remove \n
    mov rbx, buff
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
    ; print prompt
    mov rax, 1
    mov rdi, 1
    mov rsi, input1_msg
    mov rdx, input1_msg_len
    syscall

    ; get input
    mov rax, 0
    mov rdi, 0
    mov rsi, content_buff
    mov rdx, 1024
    syscall
    mov r12, rax
    ; open file
    mov rax, 2
    mov rdi, buff
    mov rsi, 1089
    mov rdx, 420
    syscall
    cmp rax, 0
    js error

    mov r13, rax

    ; write file
    mov rax, 1
    mov rdi, r13
    mov rsi, content_buff
    mov rdx, r12
    syscall

    ; finish
    mov rax, 1
    mov rdi, 1
    mov rsi, succ_msg
    mov rdx, succ_msg_len
    syscall

    jmp exit

error:
    mov rax, 1
    mov rdi, 1
    mov rsi, error_msg
    mov rdx, error_msg_len
    syscall

    jmp exit

exit:
    mov rax, 60
    xor rdi, rdi
    syscall