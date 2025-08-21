# Task 4 - Composite Palindrome (35p)

Cosminel, a big fan of [palindromes](#palindrome), would do anything to deal with them.
So, he considers the following problem: given a vector of \$N\$ words, he wants to find the longest palindrome formed by concatenating a [subsequence](#subsequence) of words, and in case of a tie, he will choose the [lexicographically smallest](#lexicographic-order) one.

Since the May Day mini-vacation just ended, Cosminel is very tired and will ask for your help to solve it.

---

#### Palindrome

A palindrome is a string of characters that remains the same when read from left to right or right to left.

Example:

* palindrome: \$\text{a}\$, \$\text{aa}\$, \$\text{abba}\$
* non-palindrome: \$\text{ab}\$, \$\text{acdc}\$

---

#### Subsequence

A subsequence of a vector \$V\$, indexed from \$0\$ and of length \$N\$, is a sequence of elements $\[V\_{i\_0}, V\_{i\_1}, \ldots, V\_{i\_{m-1}}]\$, where \$i\_{k-1} < i\_k\$ for any \$k \in {1, \ldots, m-1}\$, \$i\_0 \geq 0\$, and \$i\_{m-1} < N\$.

Example:
\$V = \[\text{Ana}, \text{are}, \text{mere}]\$

* Some valid subsequences: $\[\text{are}]\$, $\[\text{Ana}, \text{mere}]\$, $\[\text{Ana}, \text{are}, \text{mere}]\$
* Some invalid subsequences: $\[\text{mere}, \text{Ana}]\$, $\[\text{Ana}, \text{mere}, \text{are}]\$

---

#### Lexicographic Order

Given strings \$A = A\_0 A\_1 \ldots A\_{n-1}\$ and \$B = B\_0 B\_1 \ldots B\_{m-1}\$, we say \$A\$ is lexicographically smaller than \$B\$ if one of the following holds:

* At the first position \$i\$ where \$A\_i \neq B\_i\$, we have \$A\_i < B\_i\$;
* \$A\_0 A\_1 \ldots A\_{n-1} = B\_0 B\_1 \ldots B\_{n-1}\$ and \$n < m\$.

Example:

* \$A = abczzz\$, \$B = abdaaa\$ \$\Longrightarrow\$ \$A \lt B\$
* \$A = a\$, \$B = aa\$ \$\Longrightarrow\$ \$A \lt B\$
* \$A = aa\$, \$B = z\$ \$\Longrightarrow\$ \$A \lt B\$

---

## Organization

The task is divided into two parts to modularize the solution. **It is recommended to solve them in order and read the rest of the statement carefully.**

Subtask 1: 5p
There are no partial scores for this subtask, so your solution must pass all associated tests.

Subtask 2: 30p
Partial scores exist for this subtask, but the tests are divided into groups 😁. To earn points for a group, all tests in that group must pass.

---

## Subtask 1 - Palindrome Check (5p)

For this subtask, you must implement a function that checks if a string is a palindrome.

```c
const int check_palindrome(const char * const str, const int len);
```

Parameters:

* **str** – the string (0-indexed);
* **len** – the length of the string **str**.

The function returns:

* **0**, if it is not a palindrome;
* **1**, if it is a palindrome.

---

## Subtask 2 - Composite Palindrome (30p)

For this subtask, you must implement a function that finds the longest lexicographically minimal palindrome obtained by concatenating a subsequence of words from a vector.

```c
char * const composite_palindrome(const char * const * const strs, const int len);
```

Parameters:

* **strs** – the vector of words (0-indexed, as well as the characters in each word);
* **len** – the number of words in the vector.

The function returns:

* the resulting string.

<span style="color:red">🚨🚨🚨 The resulting string must be allocated on the <b>heap</b>!!! 🚨🚨🚨</span>

---

## Constraints

* \$1 \leq |str\_{1,2}| \leq 10\$ → Maximum length of a string (subtask 1 + 2)
* \$|strs| = 15\$ → Number of words in the vector `strs` (subtask 2)
* \$str\_1 \in {a, b, \ldots, z}^\*\$ → Words consist of English letters (subtask 1)
* \$str\_2 \in {a, b}^\*\$ → Words consist only of characters `a` and `b` (subtask 2)

---

## Using and interpreting the checker

The checker can be used individually for each subtask, but **not before compiling** the sources using **make**.

* Run **./checker 1** to check the first subtask;
* Run **./checker 2** to check the second subtask;
* Run **./checker** to check both subtasks.

Once the checker is run:

* You will see your score in the console;
* If the implementation is incorrect, the console will display the index of the first failing test (0-indexed) in that group to help with debugging.
