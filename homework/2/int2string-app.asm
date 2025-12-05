section .bss
buffer resb 12

section .text
global _start

_start:
    mov eax, 123456789
    mov esi, buffer
    call int2str

    mov edx, eax
    mov ecx, buffer
    mov ebx, 1
    mov eax, 4          ; sys_write
    int 0x80

    mov eax, 1
    xor ebx, ebx
    int 0x80

int2str:
    push ebx
    push ecx
    push edx
    push edi

    mov edi, esi
    mov ebx, 10
    xor ecx, ecx

    cmp eax, 0
    jge .positive
    neg eax
    mov byte [esi], '-'
    inc esi

.positive:
    mov edx, 0
.convert_loop:
    xor edx, edx
    div ebx
    push dx
    inc ecx
    test eax, eax
    jnz .convert_loop

.write_digits:
    pop dx
    add dl, '0'
    mov [esi], dl
    inc esi
    loop .write_digits

    mov eax, esi
    sub eax, edi

    pop edi
    pop edx
    pop ecx
    pop ebx
    ret
