# Task 2 - Operations (25p)

Cosminel, a big fan of modern literature, wants to split a philosophical text into words using certain delimiters and then sort these words using the `qsort` function. Sorting will be done first by word length, and in case of equality, lexicographically.

You need to implement 2 functions with the signatures

```c
void get_words(char *s, char **words, int number_of_words);
void sort(char **words, int number_of_words, int size);
```

in the file `task3.asm`.

The `get_words` function receives the text, an array of strings in which you must store the words that will later be sorted, and the number of words. The `sort` function receives the array of words, the number of words, and the size of a word.

## Notes:

* The length of the text is less than 1000 characters;
* The word array will have at most 100 words, each with up to 100 characters;
* The delimiters to consider are: `" ,.\n"`
* You are **not allowed** to use any sorting method other than `qsort`. Using any other method will result in losing points for this task.

## Example

```
number_of_words: 9
s: "Ana are 27 de mere, si 32 de pere."
after calling get_words: words = ["Ana", "are", "27", "de", "mere", "si", "32", "de", "pere"]
after calling sort: words = ["27", "32", "de", "de", "si", "Ana", "are", "mere", "pere"]
```

## Hint:

* For more information about `qsort`, you can visit: [https://man7.org/linux/man-pages/man3/qsort.3.html](https://man7.org/linux/man-pages/man3/qsort.3.html)
