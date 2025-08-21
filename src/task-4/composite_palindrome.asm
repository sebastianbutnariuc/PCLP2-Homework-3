section .text
global check_palindrome
global composite_palindrome

extern strlen
extern malloc
extern strcpy
extern strcat
extern free
extern strcmp
extern qsort
extern strdup

check_palindrome:
    ; create a new stack frame
    enter 0, 0

    xor eax, eax

    push ebx
    push esi
    push edi

    ; const char * const str
    mov ebx, [ebp + 8]
    ; len
    mov edx, [ebp + 12]

    ;; edi = len / 2
    mov edi, edx
    ; edi / 2 (cand shiftez la dreapta impart cu puteri ale lui 2)
    shr edi, 1

    xor ecx, ecx
for:
    ;; ecx < len/2
    cmp ecx, edi
    jge palindrom

    ; al = str[ecx]
    mov al, [ebx + ecx]
    ; esi = len
    mov esi,edx
    dec esi
    sub esi, ecx
    ; ah = str[len - i - 1]
    mov ah, [ebx + esi]

    cmp al, ah
    jne nu_e_palindrom

    inc ecx
    jmp for

palindrom:
    pop edi
    pop esi
    pop ebx
    ; daca e palindorm ret 1
    mov eax, 1

    leave
    ret

nu_e_palindrom:
    pop edi
    pop esi
    pop ebx
    ; daca nu e, returnez 0
    mov eax, 0

    leave
    ret

;; char* find_string(int *x, const char * const * const strs, const int k)
; returneaza "combinarea" sirul palindrom de la k-ul la care ma aflu
; NULL daca nu e palindrom
find_string:
    ; create a new stack frame
    enter 0, 0

    xor eax, eax

    ;; variabile locale
    ; len, i si new
    sub esp, 12

    push ebx
    push esi
    push edi

    ; len = 0
    mov dword [ebp - 4], 0

    ; i = 1
    mov dword [ebp - 8], 1
.for_strlen:
    ;; if (i <= k)
    ; ecx = i
    mov ecx, [ebp - 8]
    ; if (i <= k)
    cmp ecx, [ebp + 16]
    jg .end_strlen

    ;; eax = x[i]
    ; eax = x
    mov eax, [ebp + 8]
    ; eax = x[i], dim int = 4
    mov eax, [eax + 4 * ecx]
    ; eax = x[i] - 1
    dec eax
    ;; ebx = strs[x[i] - 1]
    ; ebx = strs
    mov ebx, [ebp + 12]
    ; dim char* = 4
    mov ebx, [ebx + 4 * eax]
    ; strs[x[i] - 1]
    push ebx
    call strlen
    ; refacem stiva dupa apelul functiei
    add esp, 4
    ; len += strlen(strs[x[i] - 1])
    add [ebp - 4], eax

    ; i++
    inc dword [ebp - 8]

    jmp .for_strlen

.end_strlen:
    ; eax = len
    mov eax, [ebp - 4]
    inc eax
    push eax
    call malloc
    ; refacem stiva dupa apelul functiei
    add esp, 4
    ; new = malloc(len+1)
    mov [ebp - 12], eax

    ;; strcpy(new, strs[x[1] - 1])
    ;; eax = x[1]
    ; eax = x
    mov eax, [ebp + 8]
    ; eax = x[1], dim int = 4
    mov eax, [eax + 4]
    ; eax = x[1] - 1
    dec eax
    ;; ebx = strs[x[1] - 1]
    ; ebx = strs
    mov ebx, [ebp + 12]
    ; dim char* = 4
    mov ebx, [ebx + 4 * eax]

    push ebx
    ; new
    push dword [ebp - 12]
    call strcpy
    ; refacem stiva dupa apelul functiei
    add esp, 8

    ; i = 2
    mov dword [ebp - 8], 2
.for_strcat:
    ; ecx = i
    mov ecx, [ebp - 8]
    ; if (i <= k)
    cmp ecx, [ebp + 16]
    jg .end_strcat

    ;; strcat(new, strs[x[i] - 1])

    ;; eax = x[i]
    ; eax = x
    mov eax, [ebp + 8]
    ; eax = x[i], dim int = 4
    mov eax, [eax + 4 * ecx]
    ; eax = x[i] - 1
    dec eax
    ;; ebx = strs[x[i] - 1]
    ; ebx = strs
    mov ebx, [ebp + 12]
    ; dim char* = 4
    mov ebx, [ebx + 4 * eax]
    push ebx
    ; new
    push dword [ebp - 12]
    call strcat
    ; refacem stiva dupa apelul functiei
    add esp, 8

    ; i++
    inc dword [ebp - 8]

    jmp .for_strcat

.end_strcat:
    ; new
    push dword [ebp - 12]
    call strlen
    ; refacem stiva dupa apelul functiei
    add esp, 4

    push eax
    ; new
    push dword [ebp - 12]
    call check_palindrome
    ; refacem stiva dupa apelul functiei
    add esp, 8

    ; if (eax == 0), adica nu e palindorm, eliberam si returnam 0
    cmp eax, 0
    je .free_and_ret_null

    ; eax = new (returnam new)
    mov eax, [ebp - 12]
    jmp .final

.free_and_ret_null:
    ; new
    push dword [ebp - 12]
    call free
    ; refacem stiva dupa apelul functiei
    add esp, 4

    ; daca nu avem string, returnam 0
    mov eax, 0
    jmp .final

.final:

    pop edi
    pop esi
    pop ebx

    ;; curat variabile locale
    add esp, 12

    leave
    ret


;; int comp(const void *a, const void* b)
comp:
    ; create a new stack frame
    enter 0,0
    xor eax, eax   

    ;; variabile locale
    sub esp, 4

    ; eax = a
    mov eax, [ebp + 8]
    ; dereferentierea *(char*)
    mov eax, [eax]
    push eax
    call strlen
    ; iesire functie (refacere stiva)
    add esp, 4
    ; var = strlen(*b)
    mov [ebp - 4], eax

    ; eax = b
    mov eax, [ebp + 12]
    ; eax = *(char*)b
    mov eax, [eax]
    push eax
    call strlen
    ; iesire functie (refacere stiva)
    add esp, 4

    ; if (eax == var)
    cmp eax, [ebp - 4]
    je comapara_lexicografic
    ; eax -= var
    sub eax, [ebp - 4]
    jmp end_cmp

comapara_lexicografic:
    ; eax = b
    mov eax, [ebp + 12]
    ; eax = *(char*)b
    mov eax, [eax]
    push eax
    ; eax = a
    mov eax, [ebp + 8]
    ; eax = *(char*)a
    mov eax, [eax]
    push eax
    call strcmp
    ; iesire functie (refacere stiva)
    add esp, 8

end_cmp:
    ; variabile locale
    add esp, 4

    leave
    ret

;; char* const combinari(const char * const * const strs, const int n, int k)
; returneaza cel mai mic lexicografic dintre cele cu aceeasi lungime facute prin indicii cuvintelor
; determinati prin combinari
combinari:
    ; create a new stack frame
    enter 0, 0

    xor eax, eax

    ;; variabile locale
    ; indice, i, aux, x, rez (ordinea asta)
    sub esp, 20

    push ebx
    push esi
    push edi

    ; indice = 0
    mov dword [ebp - 4], 0
    ; i = 1
    mov dword [ebp - 8], 1
    ; aux = NULL
    mov dword [ebp - 12], 0
    ;; x = malloc((n + 1) * sizeof(int))
    ; 6435 numar maxim de combinari C de 15 luate cate 7
    ; sizeof(int) = 4
    push dword 25740
    call malloc
    ; refacem stiva dupa apelul functiei
    add esp, 4
    ; x = eax
    mov [ebp - 16], eax

    ;; rez = malloc(6435 * sizeof(char*))
    push dword 25740
    call malloc
    ; refacem stiva dupa apelul functiei
    add esp, 4
    ; rez = eax
    mov [ebp - 20], eax

    ; x[0] = 0
    ; x
    mov eax, [ebp - 16]
    ; x[0]
    mov dword [eax], 0

    ;; x[1] = 0
    ; eax = x
    mov eax, [ebp - 16]
    ; x[1] = 0
    mov dword [eax + 4], 0

    ;; while (i > 0)
.while_greater_than_zero:
    ; ecx = i
    mov ecx, [ebp - 8]
    ; if (i > 0)
    cmp ecx, 0
    jle .end_greater_than_zero

.while_less_than_n:
    ; ecx = i
    mov ecx, [ebp - 8]
    ; eax = x
    mov eax, [ebp - 16]
    ; eax = x[i]
    mov eax, [eax + 4 * ecx]
    ; ecx = n
    mov ecx, [ebp + 12]
    cmp eax, ecx
    jge .end_less_than_n

    ; ecx = i
    mov ecx, [ebp - 8]
    ; eax = x
    mov eax, [ebp - 16]
    ; x[i]++
    inc dword [eax + 4 * ecx]

    ; if (i == k)
    ; ecx = i
    mov ecx, [ebp - 8]
    ; eax = k
    mov eax, [ebp + 16]
    cmp ecx, eax
    jne .go_to_next_elem

    ;; aux = find_string(x, strs, i)
    ; x
    push dword [ebp - 8]
    ; strs
    push dword [ebp + 8]
    ; i
    push dword [ebp - 16]
    call find_string
    ; refacem stiva dupa apelul functiei
    add esp, 12
    ; if (eax == 0), nu avem de rezultat sa adaugam
    cmp eax, 0
    je .next_less_than_n

    ;; rez[indice++] = aux;
    ; ebx = rez
    mov ebx, [ebp - 20]
    ; ecx = indice
    mov ecx, [ebp - 4]
    ; rez[indice] = aux(eax)
    mov [ebx + 4 * ecx], eax
    ; indice++
    inc dword [ebp - 4]

    jmp .next_less_than_n

.go_to_next_elem:
    ; ecx = i
    mov ecx, [ebp - 8]
    ; i++
    inc dword [ebp - 8]

    ;; x[i - 1]
    ; eax = x
    mov eax, [ebp - 16]
    ; eax = x[i - 1]
    mov eax, [eax + 4 * ecx]
    ; ecx = i
    mov ecx, [ebp - 8]
    ; ebx = x
    mov ebx, [ebp - 16]
    ; x[i] = x[i - 1]
    mov [ebx + 4 * ecx], eax

.next_less_than_n:
    jmp .while_less_than_n

.end_less_than_n:
    ; i--
    dec dword [ebp - 8]
    jmp .while_greater_than_zero

.end_greater_than_zero:

    ;; free(x)
    mov eax, [ebp - 16]
    push eax
    call free
    ; refacem stiva dupa apelul functiei
    add esp, 4

    ;; aux = NULL
    mov dword [ebp - 12], 0

    ;; qsort(rez, indice, sizeof(char*), comp)
    push comp
    ; sizeof(char*)
    push dword 4
    ; indice
    push dword [ebp - 4]
    ; rez
    push dword [ebp - 20]
    call qsort
    ; refacem stiva dupa apelul functiei
    add esp, 16

    ;; if (rez[0])
    ; eax = rez
    mov eax, [ebp - 20]
    ; eax = rez[0]
    mov eax, [eax]

    ;; if (rez[0] == 0) nu mai duplicam
    cmp eax, 0
    je .after_if

    ;; aux = strdup(rez[0])
    push eax
    call strdup
    ; refacem stiva dupa apelul functiei
    add esp, 4

    ; aux = eax
    mov [ebp - 12], eax

.after_if:
    ;; for (i = 0; i < indice; i++)
    ;;      free(rez[i])
    mov dword [ebp - 8], 0
.for_free:
    ; ecx = i
    mov ecx, [ebp - 8]
    ; if (i < indice)
    cmp ecx, [ebp - 4]
    jge .after_for_free

    ; eax = rez
    mov eax, [ebp - 20]
    ;; free(rez[i])
    ; rez[i]
    push dword [eax + 4 * ecx]
    call free
    ; refacem stiva dupa apelul functiei
    add esp, 4

    ; i++
    inc dword [ebp - 8]
    jmp .for_free

.after_for_free:
    ;; free(rez)
    mov eax, [ebp - 20]
    push eax
    call free
    ; refacem stiva dupa apelul functiei
    add esp, 4

    ; return aux
    mov eax, [ebp - 12]

    pop edi
    pop esi
    pop ebx

    ;; curat variable locale
    add esp, 20

    leave
    ret


;; char * const composite_palindrome(const char * const * const strs, const int len)
; calculez toate combinarile (pre-selectate fiind cele mai lungi cuvinte din etapa respectiva)
; compar toate rezultatele si il returnez pe cel mai lung
composite_palindrome:
    ; create a new stack frame
    enter 0, 0

    xor eax, eax

    ;; varibaile locale - in aceasta ordine
    ; indice, i, aux, rez
    sub esp, 16

    push ebx
    push esi
    push edi

    ;; indice = 0
    mov dword [ebp - 4], 0

    ;; rez = malloc(len * sizeof(char*))
    ; eax = len
    mov eax, [ebp + 12]
    ; eax = len * 4
    shl eax, 2
    push eax
    call malloc
    ; refacem stiva dupa apelul functiei
    add esp, 4
    ; rez = eax
    mov [ebp - 16], eax

    ;; aux = NULL
    mov dword [ebp - 12], 0

    ;; primul for (fac vector de rezultate ale fiecarei combianri)

    ; i = 0
    mov dword [ebp - 8], 0
.for_create_rez:
    ; ecx = i
    mov ecx, [ebp - 8]
    ;; if (i < len)
    cmp ecx, [ebp + 12]
    jge .end_for_create_rez

    ;; aux = combinari(strs, len, len - i)
    ; eax = len
    mov eax, [ebp + 12]
    ; eax = len - i
    sub eax, ecx
    ; len - i
    push eax
    ; len
    push dword [ebp + 12]
    ; strs
    push dword [ebp + 8]
    call combinari
    ; refacem stiva dupa apelul functiei
    add esp, 12

    ;; if (eax)
    cmp eax, 0
    je .next_for_create_rez

    ;; rez[indice++] = eax
    ; ebx = rez
    mov ebx, [ebp - 16]
    ; ecx = indice
    mov ecx, [ebp - 4]
    ; rez[indice] = eax
    mov [ebx + 4 * ecx], eax

    ;; indice++
    inc dword [ebp - 4]

.next_for_create_rez:
    ; i++
    inc dword [ebp - 8]
    jmp .for_create_rez

.end_for_create_rez:
    ;; qsort(rez, indice, sizeof(char*), comp)
    push comp
    ; sizeof(char*)
    push dword 4
    ; indice
    push dword [ebp - 4]
    ; rez
    push dword [ebp - 16]
    call qsort
    ; refacem stiva dupa apelul functiei
    add esp, 16

    ;; if (rez[0])
    ; eax = rez
    mov eax, [ebp - 16]
    ; eax = rez[0]
    mov eax, [eax]
    ; if (rez[0] == 0), nu avem ce sa alocam, deci sarim
    cmp eax, 0
    je .after_if

    ;; aux = strdup(rez[0])
    push eax
    call strdup
    ; refacem stiva dupa apelul functiei
    add esp, 4

    ; aux = eax
    mov [ebp - 12], eax

.after_if:
    ;; free rez

    ; i = 0
    mov dword [ebp - 8], 0
.for_free:
    ; ecx = i
    mov ecx, [ebp - 8]
    ; if (i < indice)
    cmp ecx, [ebp - 4]
    jge .after_for_free

    ;; free(rez[i])
    ; eax = rez
    mov eax, [ebp - 16]
    ; eax = rez[i]
    mov eax, [eax + 4 * ecx]

    push eax
    call free
    ; refacem stiva dupa apelul functiei
    add esp, 4

    ; i++
    inc dword [ebp - 8]
    jmp .for_free

.after_for_free:
    ;; free(rez)
    push dword [ebp - 16]
    call free
    ; refacem stiva dupa apelul functiei
    add esp, 4

    ;; return aux
    mov eax, [ebp - 12]

    pop edi
    pop esi
    pop ebx

    ;; curat variabile locale
    add esp, 16

    leave
    ret

