section .data
    ; indice pentru primul nod min gasit
    min_idx dd 0
    ; indice pentru al doilea nod min gasit
    min_idy dd 0
    ; nr elemente
    n dd 0
    ; adresa inceput lista
    list dd 0

section .text
global sort

;   struct node {
;    int val;
;    struct node* next;
;   };

;; struct node* sort(int n, struct node* node);
;   The function will link the nodes in the array
;   in ascending order and will return the address
;   of the new found head of the list
; @params:
;   n -> the number of nodes in the array
;   node -> a pointer to the beginning in the array
;   @returns:
;   the address of the head of the sorted list
sort:
    ; create a new stack frame
    enter 0, 0
    xor eax, eax

    push ebx
    push esi
    push edi

    ; node vector address
    mov ebx, [ebp + 12]
    ; n
    mov edx, [ebp + 8]
    mov [n], edx

    ;; folosesc ideea de la selection sort
loop:

    ;; aflu indicele primului element cu next NULL
    ; iterator i (i = 0)
    xor ecx, ecx
repeat_1:
    ; i < n
    cmp ecx, [n]
    jge end_repeat_1
    ; edx = evx[ecx].next (+4 vine de la campul next)
    mov edx, [ebx + ecx * 8 + 4]
    ; if (ebx[ecx].next == NULL)
    cmp edx, 0
    jne next_repeat_1
    ; min_idx = i
    mov [min_idx], ecx
    ; break
    jmp end_repeat_1
next_repeat_1:
    inc ecx
    jmp repeat_1
end_repeat_1:

    ;; aflu indicele minimului cu next NULL
    ; i = 0
    xor ecx, ecx
repeat_2:
    ; i < n
    cmp ecx, [n]
    jge end_repeat_2
    ; edx = ebx[ecx].next
    mov edx, [ebx + ecx * 8 + 4]
    ; if (ebx[ecx].next == NULL)
    cmp edx, 0
    jne next_repeat_2
    mov esi, [min_idx]
    ; eax = ebx[min_idx].val
    mov eax, [ebx + esi * 8]
    ; edx = ebx[ecx].val
    mov edx, [ebx + ecx * 8]
    cmp edx, eax
    jge next_repeat_2
    ; min_idx = i
    mov [min_idx], ecx
next_repeat_2:
    inc ecx
    jmp repeat_2
end_repeat_2:

    ; fac min_idy -1 ca sa verific daca nu gaseste un al doilea min
    ; adica daca a trminat de sortat
    mov dword [min_idy], -1

    ; i = 0
    xor ecx, ecx
repeat_3:
    ; i < n
    cmp ecx, [n]
    jge end_repeat_3
    ; edx = ebx[ecx].next
    mov edx, [ebx + ecx * 8 + 4]
    ; if (ebx[ecx].next == NULL)
    cmp edx, 0
    jne next_repeat_3
    cmp ecx, [min_idx]
    je next_repeat_3
    ; min_idy = i
    mov [min_idy], ecx
    ; break
    jmp end_repeat_3
next_repeat_3:
    inc ecx
    jmp repeat_3
end_repeat_3:

    ; if (min_idy == -1) break;
    cmp dword [min_idy], -1
    je end_loop

    ; i = 0
    xor ecx, ecx
repeat_4:
    ; i < n
    cmp ecx, [n]
    jge end_repeat_4
    ; edx = ebx[ecx].next
    mov edx, [ebx + ecx * 8 + 4]
    ; if (ebx[ecx].next == NULL)
    cmp edx, 0
    jne next_repeat_4
    ; if (i == min_idx)
    cmp ecx, [min_idx]
    je next_repeat_4
    mov esi, [min_idy]
    ; eax = ebx[min_idy].val
    mov eax, [ebx + esi * 8]
    ; edx = ebx[ecx].val
    mov edx, [ebx + ecx * 8]
    ; if (node[i].val < node[min_idy].val)
    cmp edx, eax
    jge next_repeat_4
    ; min_idy = i
    mov [min_idy], ecx
next_repeat_4:
    inc ecx
    jmp repeat_4
end_repeat_4:
    ; ecx = min_idy
    mov ecx, [min_idy]
    ; 8 = dimensiunea unei celule
    imul ecx, 8
    add ecx, ebx
    mov esi, ecx
    mov edi, [min_idx]
    ; node[min_idx].next = &(node[min_idy])
    mov [ebx + edi * 8 + 4], esi

continue_loop:
    jmp loop

end_loop:  
    ;; determin minimul si pun adresa lui in list
    ; eax = 0 (preuspun ca min e pe poz 0)
    mov eax, 0

    ; i = 0
    xor ecx, ecx
repeat_5:
    cmp ecx, [n]
    ; i < n
    jge end_repeat_5
    ; edx = ebx[ecx].val
    mov edx, [ebx + ecx * 8]
    ; edi = ebx[eax].val
    mov edi, [ebx + eax * 8]
    cmp edx, edi
    jge next_repeat_5
    mov eax, ecx
next_repeat_5:
    inc ecx
    jmp repeat_5
end_repeat_5:

    ;; eax fiind indicele minimului
    imul eax, 8
    add eax, ebx
    ; list = &(ebx[eax])
    mov [list], eax
    ; return list
    mov eax, [list]

    pop edi
    pop esi
    pop ebx

    leave
    ret
