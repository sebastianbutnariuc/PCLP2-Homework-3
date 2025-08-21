section .data
    ; tokens pentru strtok (separatori cuvinte)
    tokens db 32, 46, 44, 10, 0

section .text
global sort
global get_words

extern strtok
extern strdup
extern strlen
extern strcmp
extern qsort

;; int comp(void *a, void *b)
comp:
    ; create a new stack frame
    enter 0,0
    xor eax, eax   

    ;; variabile locale
    sub esp, 4

    ; eax = b
    mov eax, [ebp + 12]
    ; dereferentierea *(char*)
    mov eax, [eax]
    push eax
    call strlen
    ; iesire functie (refacere stiva)
    add esp, 4
    ; var = strlen(*b)
    mov [ebp - 4], eax

    ; eax = a
    mov eax, [ebp + 8]
    ; eax = *(char*)a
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

;; sort(char **words, int number_of_words, int size)
;  functia va trebui sa apeleze qsort pentru soratrea cuvintelor 
;  dupa lungime si apoi lexicografix
sort:
    ; create a new stack frame
    enter 0, 0
    xor eax, eax

    push ebx
    push esi
    push edi 

    push comp
    ; size
    push dword [ebp + 16]
    ; nr words
    push dword [ebp + 12]
    ; words vector
    push dword [ebp + 8]
    call qsort
    ; iesire functie (refacere stiva)
    add esp, 16

    pop edi
    pop esi
    pop ebx

    leave
    ret

;; get_words(char *s, char **words, int number_of_words)
;  separa stringul s in cuvinte si salveaza cuvintele in words
;  number_of_words reprezinta numarul de cuvinte
get_words:
    ; create a new stack frame
    enter 0, 0
    xor eax, eax

    push ebx
    push esi
    push edi 

    ;; variabile locale
    sub esp, 4
    ; indice
    mov dword [ebp-4], 0

    ; s
    mov ebx, [ebp + 8]
    ; words
    mov edx, [ebp + 12]
    ; number_of_words
    mov esi, [ebp + 16]

    push ebx
    call strdup
    ; iesire functie (refacere stiva)
    add esp, 4
    ; ebx = strdup(s)
    mov ebx, eax

    ;; eax = strtok(s, tokens)
    push dword tokens
    push ebx
    call strtok
    ; iesire functie (refacere stiva)
    add esp, 8

do:
    ; if (eax == NULL)
    cmp eax, 0
    je end

    ;; words[indice] = strdup(eax)
    push eax
    call strdup
    ; iesire functie (refacere stiva)
    add esp, 4

    ; indice
    mov ecx, [ebp - 4]

    ; reincaraca adresa vectorului words
    mov edx, [ebp + 12]
    ; reincaraca adresa vectorului words
    mov [edx + ecx * 4], eax

    ; indice++
    inc dword [ebp - 4]

    ;; eax = strtok(NULL, tokens)
    push dword tokens
    ; NULL
    push 0
    call strtok
    ; iesire functie (refacere stiva)
    add esp, 8

    jmp do
end:
    pop edi
    pop esi
    pop ebx

    leave
    ret

