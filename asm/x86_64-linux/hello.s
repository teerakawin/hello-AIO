.section .rodata
default_message:
    .asciz "hello"

usage_prefix:
    .ascii "Usage: "

usage_suffix:
    .ascii " [options] [message]\n"
    .ascii "Options:\n"
    .ascii "  -h, --help       Show this help message\n"
    .ascii "  -v, --version    Show version info\n"
    .ascii "  -c, --change     Change the output\n"
    .ascii "  -g, --greeting   Does the same thing as --change\n"

usage_suffix_len = . - usage_suffix

version_text:
    .asciz "hello version 1.0.0\n"
version_len = . - version_text - 1

change_error:
    .ascii "-c requires a message\n"
change_error_len = . - change_error

greeting_error:
    .ascii "-g requires a message\n"
greeting_error_len = . - greeting_error

unknown_prefix:
    .ascii " unknown option: "
unknown_prefix_len = . - unknown_prefix

newline:
    .byte 10

arg_help:      .asciz "--help"
arg_h:         .asciz "-h"
arg_version:   .asciz "--version"
arg_v:         .asciz "-v"
arg_change:    .asciz "--change"
arg_c:         .asciz "-c"
arg_greeting:  .asciz "--greeting"
arg_g:         .asciz "-g"

.section .bss
.lcomm message_ptr, 8
.lcomm program_ptr, 8
.lcomm current_arg, 8
.lcomm argc_saved, 8
.lcomm argv_saved, 8
.lcomm error_ptr, 8
.lcomm error_len, 8

.section .text
.global _start

_start:
    mov (%rsp), %rax
    mov %rax, argc_saved
    lea 8(%rsp), %rax
    mov %rax, argv_saved

    mov (%rax), %rcx
    mov %rcx, program_ptr

    lea default_message(%rip), %rax
    mov %rax, message_ptr

    mov $1, %r12               # i = 1

parse_loop:
    cmp argc_saved, %r12
    jge print_message

    mov argv_saved, %rax
    mov (%rax,%r12,8), %rsi
    mov %rsi, current_arg

    # --help / -h
    lea arg_help(%rip), %rdi
    call strcmp
    test %rax, %rax
    jz show_help

    mov current_arg, %rsi
    lea arg_h(%rip), %rdi
    call strcmp
    test %rax, %rax
    jz show_help

    # --version / -v
    mov current_arg, %rsi
    lea arg_version(%rip), %rdi
    call strcmp
    test %rax, %rax
    jz show_version

    mov current_arg, %rsi
    lea arg_v(%rip), %rdi
    call strcmp
    test %rax, %rax
    jz show_version

    # --change / -c
    mov current_arg, %rsi
    lea arg_change(%rip), %rdi
    call strcmp
    test %rax, %rax
    jz change_message

    mov current_arg, %rsi
    lea arg_c(%rip), %rdi
    call strcmp
    test %rax, %rax
    jz change_message

    # --greeting / -g
    mov current_arg, %rsi
    lea arg_greeting(%rip), %rdi
    call strcmp
    test %rax, %rax
    jz greeting_message

    mov current_arg, %rsi
    lea arg_g(%rip), %rdi
    call strcmp
    test %rax, %rax
    jz greeting_message

    # If first character is '-', unknown option.
    mov current_arg, %rax
    cmpb $'-', (%rax)
    je unknown_option

    # Positional argument: message = argv[i]
    mov %rax, message_ptr
    inc %r12
    jmp parse_loop

change_message:
greeting_message:
    # Both options require the following argument.
    lea 1(%r12), %rax
    cmp argc_saved, %rax
    jge missing_value

    inc %r12
    mov argv_saved, %rax
    mov (%rax,%r12,8), %rax
    mov %rax, message_ptr
    inc %r12
    jmp parse_loop


missing_value:
    # Decide which option-specific error to print.
    mov current_arg(%rip), %rsi
    lea arg_c(%rip), %rdi
    call strcmp
    test %rax, %rax
    jz missing_c

    mov current_arg(%rip), %rsi
    lea arg_change(%rip), %rdi
    call strcmp
    test %rax, %rax
    jz missing_c

    # -g / --greeting
    lea greeting_error(%rip), %rax
    mov %rax, error_ptr(%rip)
    mov $greeting_error_len, %rax
    mov %rax, error_len(%rip)
    jmp missing_print

missing_c:
    lea change_error(%rip), %rax
    mov %rax, error_ptr(%rip)
    mov $change_error_len, %rax
    mov %rax, error_len(%rip)

missing_print:
    # Executable name
    mov $2, %rdi
    mov program_ptr(%rip), %rsi
    call write_cstr

    # ": "
    mov $2, %rdi
    lea colon_space(%rip), %rsi
    mov $2, %rdx
    call write_buf

    # Selected error message (reload after helper calls!)
    mov $2, %rdi
    mov error_ptr(%rip), %rsi
    mov error_len(%rip), %rdx
    call write_buf

    mov $1, %rdi
    jmp exit_program

unknown_option:
    # program name, prefix, and unknown argument to stderr.
    mov $2, %rdi
    mov program_ptr, %rsi
    mov $unknown_prefix_len, %rdx
    lea unknown_prefix(%rip), %rsi
    # Print prefix with program name using separate writes.
    mov $2, %rdi
    mov program_ptr, %rsi
    call write_cstr
    mov $2, %rdi
    lea unknown_prefix(%rip), %rsi
    mov $unknown_prefix_len, %rdx
    call write_buf
    mov $2, %rdi
    mov current_arg, %rsi
    call write_cstr
    mov $2, %rdi
    lea newline(%rip), %rsi
    mov $1, %rdx
    call write_buf
    mov $1, %rdi
    jmp exit_program

show_help:
    # Print "Usage: "
    mov $1, %rdi
    lea usage_prefix(%rip), %rsi
    mov $7, %rdx
    call write_buf

    # Print executable name
    mov $1, %rdi
    mov program_ptr(%rip), %rsi
    call write_cstr

    # Print the rest of the help text
    mov $1, %rdi
    lea usage_suffix(%rip), %rsi
    mov $usage_suffix_len, %rdx
    call write_buf

    jmp exit_ok

show_version:
    mov $1, %rdi
    lea version_text(%rip), %rsi
    mov $version_len, %rdx
    call write_buf
    jmp exit_ok

print_message:
    mov $1, %rdi
    mov message_ptr, %rsi
    call write_cstr
    mov $1, %rdi
    lea newline(%rip), %rsi
    mov $1, %rdx
    call write_buf
    jmp exit_ok

# strcmp(rdi = expected, rsi = actual)
# Returns 0 when strings match.
strcmp:
.compare:
    movzbq (%rdi), %rax
    movzbq (%rsi), %rcx
    cmp %rax, %rcx
    jne .not_equal
    test %rax, %rax
    je .equal
    inc %rdi
    inc %rsi
    jmp .compare
.not_equal:
    mov $1, %rax
    ret
.equal:
    xor %rax, %rax
    ret

# write_buf(rdi = fd, rsi = buffer, rdx = length)
write_buf:
    mov $1, %rax
    syscall
    ret

# write_cstr(rdi = fd, rsi = NUL-terminated string)
write_cstr:
    push %rdi
    mov %rsi, %rdi
    xor %rdx, %rdx
.length_loop:
    cmpb $0, (%rdi,%rdx)
    je .length_found
    inc %rdx
    jmp .length_loop
.length_found:
    pop %rdi
    jmp write_buf

# print_error_template: rdi=program name, rsi=format, rdx=len
# Emits program name and message in a simple no-libc way.
print_error_template:
    push %rsi
    push %rdx
    mov $2, %rdi
    mov program_ptr, %rsi
    call write_cstr
    mov $2, %rdi
    lea colon_space(%rip), %rsi
    mov $2, %rdx
    call write_buf
    pop %rdx
    pop %rsi
    mov $2, %rdi
    # The format string is not formatted without libc; use option text.
    # Keep this path simple by printing the supplied literal.
    call write_buf
    ret

exit_ok:
    xor %rdi, %rdi
exit_program:
    mov $60, %rax
    syscall

.section .rodata
colon_space:
    .ascii ": "

