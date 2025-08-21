# Task 1

As long as I have at least two nodes with the `next` field `NULL`:

* I search for the first node with `next` equal to `NULL` and set `min_idx` to the element’s index.
* I search for the minimum among the nodes with `next` equal to `NULL` and put the index in `min_idx`.
* I search for the first node with `next` equal to `NULL` that is different from node `[min_idx]` and set `min_idy`.

  > If such a node does not exist, it means the sorting is finished, so I exit the loop.
* I search for the minimum among the nodes with `next` equal to `NULL`, different from `node[min_idx]`, and put it in `min_idy`.
* `node[min_idx].next = &node[min_idy]`

*Note: multiply `ecx` by 8 because `ecx` is the index, and the size of a cell in the list is 8.*

# Task 2

## get_words

```
    s_new = strdup(s);
    p = strtok(s_new, tokens);
    while (p) {
        words[indice++] = strdup(p);
        p = strtok(NULL, tokens);
    }

```

I copied `s` because it is an immutable string, and `strtok` modifies it. Using `strtok`, I extracted each word and allocated it, adding it to the array of words. I saved the index as a local variable (I noticed that if I used `ecx`, it would get modified by function calls).


## sort

In the `sort` function, I pushed the parameters onto the stack and called `qsort`.

### `comp` function

Using `strlen` and saving the first usage (the length of the first string) in a local variable, to avoid it being modified, I compare the lengths and return the difference. If they are equal, I return `strcmp` of the strings. I extract the parameters from the stack, then dereference (`*(char**)`) to convert `void*` to `char**` and obtain the `char*` element (word) at that address.


# Task 3

```
    daca n < k
        returnez 0
    daca n == k
        returnez 1
    altfel (adica n > k)
        for (i = 1; i <k; i++)
            result += kfib(n - i, k)
    returnez result
```

What I did: I put `i` and `result` as local variables. They need to be kept local because they are used when exiting recursion, for the next recursive call.

# Task 4

## Check palindrom

I start from both ends of the string toward the middle, and if I find two different characters, I exit with `eax = 0`; otherwise (if I have finished traversing), with `eax = 1`.

## Composite palindrom

I used iterative backtracking, the idea of combinations. The combinations are in a vector `x`, which determines the indices of the words. The idea is to start from the end, make combinations of `n` words, `n - 1`, etc., to find the longest one. In the `find_string` function, I concatenate the *combinations* and check if it is a palindrome; if it is, I return it. In the `combinari` function, I keep all the words, then at the end I sort them in ascending order and return the first one (if they have the same length, lexicographic order). In `composite_palindrom`, I put all obtained results into a word vector, sort it according to the rule, and return the first element. (Initially I made a mistake, I didn’t consider that it’s not necessary to have multiple combined words, but rather to take into account that some combinations can be longer depending on the length of the words.)

```
char* find_string(int *x, const char * const * const strs, const int k) {
    int len = 0;
    int ok = 0;
    for (int i = 1; i <= k; i++) {
        len += strlen(strs[x[i] - 1]);
    }
    char *new = (char*) malloc((len + 1) * sizeof(char));
    strcpy(new, strs[x[1] - 1]);
    for (int i = 2; i <= k; i++) {
        strcat(new, strs[x[i] - 1]);
    }
    if (check_palindrome(new, strlen(new))) {
        ok = 1;
    }
    if (ok) {
        return new;
    }
    free(new);
    return NULL;
}

int comp(const void *a, const void* b) {
    char *x = *(char**) a;
    char *y = *(char**) b;

    int s1 = strlen(x);
    int s2 = strlen(y);
    if (s1 == s2)
        return strcmp(x, y);
    return s2 - s1;
}

char* const combinari(const char * const * const strs, const int n, int k) {
    int indice = 0;
    char **rez = (char**) malloc(6435 * sizeof(char*));
    int i = 1;
    int *x = (int*) malloc(6435 * sizeof(int));
    x[0] = 0;
    x[i] = 0;
    while (i > 0) {
        while (x[i] < n) {
            x[i]++;
            if (i == k) {
                char *aux = find_string(x, strs, i);
                if (aux) {
                    rez[indice++] = aux;
                }
            } else {
                i++;
                x[i] = x[i - 1];
            }
        }
        i--;
    }
    free(x);
    char *fin = NULL;

    qsort(rez, indice, sizeof(char*), comp);
    if (rez[0]) {
        fin = strdup(rez[0]);
    }

    for (i = 0; i < indice; i++) {
        free(rez[i]);
    }
    free(rez);

    return fin;
}

char * const composite_palindrome(const char * const * const strs, const int len) {
    char **auxx = malloc(len * sizeof(char*));
    char *aux = NULL;
    int c = 0;
    for (int i = 0; i < len; i++) {
        aux = NULL;
        aux = combinari(strs, len, len - i);
        if (aux) {
            auxx[c] = aux;
            c++;
        }
    }
    qsort(auxx, c, sizeof(char*), comp);
    if (auxx[0]) {
        aux = strdup(auxx[0]);
    }
    for(int i = 0; i < c; i++) {
        free(auxx[i]);
    }
    free(auxx);
    return aux;
}
```
