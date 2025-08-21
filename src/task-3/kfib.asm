section .text
global kfib

kfib:
    ; create a new stack frame
    enter 0, 0
    xor eax, eax

    push ebx
    push esi
    push edi

    ;; variabile locale
    sub esp, 8
    ; iterator
    mov dword [ebp - 4], 1
    ; rezultat
    mov dword [ebp - 8], 0

    ; n
    mov ebx, [ebp + 8]
    ; k
    mov edx, [ebp + 12]

    cmp ebx, edx
    jg recursiv
    jl ret_0
ret_1:
    ; return 1
    mov eax, 1
    jmp end

ret_0:
    xor eax, eax
    jmp end

recursiv:
    ; edx = k
    mov edx, [ebp + 12]
    ; if (iterator <= k)
    cmp [ebp - 4], edx
    jg final_recursiv

    ;; eax = kfib(n - i, k)
    mov edx, [ebp + 8]
    ; edx = n - i
    sub edx, [ebp - 4]
    ; k
    push dword [ebp + 12]
    push edx
    call kfib

    ;; result += eax
    add [ebp - 8], eax
    ;; i++
    inc dword [ebp - 4]
    jmp recursiv

final_recursiv:
    ; return rezultat
    mov eax, [ebp - 8]

end:
    pop edi
    pop esi
    pop ebx

    leave
    ret

