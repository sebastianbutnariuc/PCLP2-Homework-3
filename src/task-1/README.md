# Task 1 - Sorting (20p)

Cosminel, a big fan of cleanliness and order, decided to store numbers in a linked list whose nodes are initially not connected. He must implement the function with the signature

```c
struct node* sort(int n, struct node* node);
```

in the file `sortari.asm`, which "links" the nodes in ascending order.

The function receives the number of nodes and the address of the array, and returns the address of the first node in the resulting list.

The structure of a node is:

```c
struct node {
    int val;
    struct node* next;
};
```

Initially, the `next` field is set to `NULL`.

## Notes:

* n >= 1
* The sequence contains consecutive distinct numbers starting from 1 (e.g., 1 2 3 ...)
* The structure of the array **must not be modified** (swapping nodes is forbidden)
* Sorting must be done **in-place**
* Auxiliary structures are allowed, as long as the resulting list uses nodes from the original array
* Using the `qsort` function from libc is **not allowed**

## Example

```
Initially:

| Address   | Value     | Next      |
| --------- | --------- | --------- |
| 0x32      | 2         | NULL      |
| 0x3A      | 1         | NULL      |
| 0x42      | 3         | NULL      |

Calling the `sort` function returns `0x3A` (the address of the node with value 1), and the vector will look like this:

| Address   | Value     | Next      |
| --------- | --------- | --------- |
| 0x32      | 2         | 0x42      |
| 0x3A      | 1         | 0x32      |
| 0x42      | 3         | NULL      |
```

## Hint:

* For implementing the sorting, you can take inspiration from [Selection Sort](https://www.geeksforgeeks.org/selection-sort/)
