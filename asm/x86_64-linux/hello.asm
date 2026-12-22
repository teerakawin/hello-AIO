; hello.asm - NASM (Intel syntax) translation of hello.s (GNU as, AT&T syntax)
;
; Build (Linux x86-64):
;   nasm -f elf64 hello.asm -o hello.o
;   ld hello.o -o hello
; NOTE: this was ai-coded this is because no one contribute this currently and even tho i hate ai generation i have no choice

bits 64
default rel                     ; all memory operands are RIP-relative

section .rodata
default_message:
    db "hello", 0

usage_prefix:
    db "Usage: "

usage_suffix:
    db " [options] [message]", 10
    db "Options:", 10
    db "  -h, --help       Show this help message", 10
    db "  -v, --version    Show version info", 10
    db "  -c, --change     Change the output", 10
    db "  -g, --greeting   Does the same thing as --change", 10
usage_suffix_len equ $ - usage_suffix

version_text:
    db "hello version 1.0.0", 10, 0
version_len equ $ - version_text - 1

change_error:
    db "-c requires a message", 10
change_error_len equ $ - change_error

greeting_error:
    db "-g requires a message", 10
greeting_error_len equ $ - greeting_error

unknown_prefix:
    db " unknown option: "
unknown_prefix_len equ $ - unknown_prefix

newline:
    db 10

colon_space:
    db ": "

arg_help:      db "--help", 0
arg_h:         db "-h", 0
arg_version:   db "--version", 0
arg_v:         db "-v", 0
arg_change:    db "--change", 0
arg_c:         db "-c", 0
arg_greeting:  db "--greeting", 0
arg_g:         db "-g", 0

section .bss
message_ptr:   resq 1
program_ptr:   resq 1
current_arg:   resq 1
argc_saved:    resq 1
argv_saved:    resq 1
error_ptr:     resq 1
error_len:     resq 1

section .text
global _start

_start:
    mov rax, [rsp]
    mov [argc_saved], rax
    lea rax, [rsp+8]
    mov [argv_saved], rax

    mov rcx, [rax]
    mov [program_ptr], rcx

    lea rax, [default_message]
    mov [message_ptr], rax

    mov r12, 1                  ; i = 1

parse_loop:
    cmp r12, [argc_saved]
    jge print_message

    mov rax, [argv_saved]
    mov rsi, [rax+r12*8]
    mov [current_arg], rsi

    ; --help / -h
    lea rdi, [arg_help]
    call strcmp
    test rax, rax
    jz show_help

    mov rsi, [current_arg]
    lea rdi, [arg_h]
    call strcmp
    test rax, rax
    jz show_help

    ; --version / -v
    mov rsi, [current_arg]
    lea rdi, [arg_version]
    call strcmp
    test rax, rax
    jz show_version

    mov rsi, [current_arg]
    lea rdi, [arg_v]
    call strcmp
    test rax, rax
    jz show_version

    ; --change / -c
    mov rsi, [current_arg]
    lea rdi, [arg_change]
    call strcmp
    test rax, rax
    jz change_message

    mov rsi, [current_arg]
    lea rdi, [arg_c]
    call strcmp
    test rax, rax
    jz change_message

    ; --greeting / -g
    mov rsi, [current_arg]
    lea rdi, [arg_greeting]
    call strcmp
    test rax, rax
    jz greeting_message

    mov rsi, [current_arg]
    lea rdi, [arg_g]
    call strcmp
    test rax, rax
    jz greeting_message

    ; If first character is '-', unknown option.
    mov rax, [current_arg]
    cmp byte [rax], '-'
    je unknown_option

    ; Positional argument: message = argv[i]
    mov [message_ptr], rax
    inc r12
    jmp parse_loop

change_message:
greeting_message:
    ; Both options require the following argument.
    lea rax, [r12+1]
    cmp rax, [argc_saved]
    jge missing_value

    inc r12
    mov rax, [argv_saved]
    mov rax, [rax+r12*8]
    mov [message_ptr], rax
    inc r12
    jmp parse_loop


missing_value:
    ; Decide which option-specific error to print.
    mov rsi, [current_arg]
    lea rdi, [arg_c]
    call strcmp
    test rax, rax
    jz missing_c

    mov rsi, [current_arg]
    lea rdi, [arg_change]
    call strcmp
    test rax, rax
    jz missing_c

    ; -g / --greeting
    lea rax, [greeting_error]
    mov [error_ptr], rax
    mov rax, greeting_error_len
    mov [error_len], rax
    jmp missing_print

missing_c:
    lea rax, [change_error]
    mov [error_ptr], rax
    mov rax, change_error_len
    mov [error_len], rax

missing_print:
    ; Executable name
    mov rdi, 2
    mov rsi, [program_ptr]
    call write_cstr

    ; ": "
    mov rdi, 2
    lea rsi, [colon_space]
    mov rdx, 2
    call write_buf

    ; Selected error message (reload after helper calls!)
    mov rdi, 2
    mov rsi, [error_ptr]
    mov rdx, [error_len]
    call write_buf

    mov rdi, 1
    jmp exit_program

unknown_option:
    ; program name, prefix, and unknown argument to stderr.
    ; (The next four instructions are overwritten below; kept from the original.)
    mov rdi, 2
    mov rsi, [program_ptr]
    mov rdx, unknown_prefix_len
    lea rsi, [unknown_prefix]
    ; Print prefix with program name using separate writes.
    mov rdi, 2
    mov rsi, [program_ptr]
    call write_cstr
    mov rdi, 2
    lea rsi, [unknown_prefix]
    mov rdx, unknown_prefix_len
    call write_buf
    mov rdi, 2
    mov rsi, [current_arg]
    call write_cstr
    mov rdi, 2
    lea rsi, [newline]
    mov rdx, 1
    call write_buf
    mov rdi, 1
    jmp exit_program

show_help:
    ; Print "Usage: "
    mov rdi, 1
    lea rsi, [usage_prefix]
    mov rdx, 7
    call write_buf

    ; Print executable name
    mov rdi, 1
    mov rsi, [program_ptr]
    call write_cstr

    ; Print the rest of the help text
    mov rdi, 1
    lea rsi, [usage_suffix]
    mov rdx, usage_suffix_len
    call write_buf

    jmp exit_ok

show_version:
    mov rdi, 1
    lea rsi, [version_text]
    mov rdx, version_len
    call write_buf
    jmp exit_ok

print_message:
    mov rdi, 1
    mov rsi, [message_ptr]
    call write_cstr
    mov rdi, 1
    lea rsi, [newline]
    mov rdx, 1
    call write_buf
    jmp exit_ok

; strcmp(rdi = expected, rsi = actual)
; Returns 0 when strings match.
strcmp:
.compare:
    movzx rax, byte [rdi]
    movzx rcx, byte [rsi]
    cmp rcx, rax
    jne .not_equal
    test rax, rax
    je .equal
    inc rdi
    inc rsi
    jmp .compare
.not_equal:
    mov rax, 1
    ret
.equal:
    xor rax, rax
    ret

; write_buf(rdi = fd, rsi = buffer, rdx = length)
write_buf:
    mov rax, 1
    syscall
    ret

; write_cstr(rdi = fd, rsi = NUL-terminated string)
write_cstr:
    push rdi
    mov rdi, rsi
    xor rdx, rdx
.length_loop:
    cmp byte [rdi+rdx], 0
    je .length_found
    inc rdx
    jmp .length_loop
.length_found:
    pop rdi
    jmp write_buf

; print_error_template: rdi=program name, rsi=format, rdx=len
; Emits program name and message in a simple no-libc way.
; (Unused by the rest of the program; kept from the original.)
print_error_template:
    push rsi
    push rdx
    mov rdi, 2
    mov rsi, [program_ptr]
    call write_cstr
    mov rdi, 2
    lea rsi, [colon_space]
    mov rdx, 2
    call write_buf
    pop rdx
    pop rsi
    mov rdi, 2
    ; The format string is not formatted without libc; use option text.
    ; Keep this path simple by printing the supplied literal.
    call write_buf
    ret

exit_ok:
    xor rdi, rdi
exit_program:
    mov rax, 60
    syscall
