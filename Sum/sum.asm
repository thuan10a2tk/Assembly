section .rodata
    msg1 db "################################", 10
    msg1_len equ $ - msg1
    msg2 db "    Add two Number Program", 10
    msg2_len equ $ - msg2
    prompt1 db "Enter number a = "
    prompt1_len equ $ - prompt1
    prompt2 db "Enter number b = "
    prompt2_len equ $ - prompt2
    error_msg db "Must enter number character!", 10
    error_msg_len equ $ -  error_msg
    result_msg db "Result = "
    result_msg_len equ $ - result_msg

section .bss
    a_buff resb 20
    b_buff resb 20
    sum_buff resb 21
section .text
    global _start

_start:
    ; print running msg
    mov rax, 1
    mov rdi, 1
    mov rsi, msg1
    mov rdx, msg1_len
    syscall

    mov rax, 1
    mov rdi, 1
    mov rsi, msg2
    mov rdx, msg2_len
    syscall

    mov rax, 1
    mov rdi, 1
    mov rsi, msg1
    mov rdx, msg1_len
    syscall

    ; get input1
    mov rax, 1
    mov rdi, 1
    mov rsi, prompt1
    mov rdx, prompt1_len
    syscall

    mov rax, 0
    mov rdi, 0
    mov rsi, a_buff
    mov rdx, 20
    syscall
    
    xor rax, rax
    xor rbx, rbx
    call str_to_num
    mov r12, rax

    ; get input2
    mov rax, 1
    mov rdi, 1
    mov rsi, prompt2
    mov rdx, prompt2_len
    syscall

    mov rax, 0
    mov rdi, 0
    mov rsi, b_buff
    mov rdx, 20
    syscall
    
    xor rax, rax
    xor rbx, rbx
    call str_to_num
    add r12, rax

    ; print result
    mov rax, 1
    mov rdi, 1
    mov rsi, result_msg
    mov rdx, result_msg_len
    syscall

    mov rax, r12
    call num_to_str

    mov rax, 1
    mov rdi, 1
    mov rdx, rcx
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

str_to_num:
.convert_loop:
    mov bl, byte [rsi]
    cmp bl, 10
    je .done
    cmp bl, 0
    je .done

    sub bl, '0'
    cmp bl, 9
    jg error
    cmp bl, 0
    jl error
    imul rax, 10
    add rax, rbx
    inc rsi
    jmp .convert_loop
.done
    ret

num_to_str:
    xor rcx, rcx
    mov rbx, 10
    mov rsi, sum_buff
    add rsi, 21
    mov byte [rsi], 10
    inc rcx
.convert_loop:
    xor rdx, rdx
    div rbx
    add dl, '0'
    dec rsi
    mov [rsi], dl
    inc rcx
    test rax, rax
    jnz .convert_loop
    ret
    