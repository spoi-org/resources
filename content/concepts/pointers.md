---
draft: false
title: "Pointers"
weight: 4
---

Unlike in other higher-level programming languages which you may be familiar with, C++ allows you to have full control over how to allocate memory. This is achieved by using pointers.

A pointer is a variable that stores a memory location instead of the value. Here's an example of code which uses pointers, and we'll explain what it does:


```cpp
#include <bits/stdc++.h>
using namespace std;

int main(){
  int a = 5; //made an int variable with value 5.
  int *b = new int(7);//made an integer pointer with value 7 at that memory location.
  int &c = a;//made an int variable which refers to the same memory location as a.
  int *d = &a;//made an int pointer which points to the same memory location as a.

  cout << a << " " << *b << " " << c << " " <<  *d << endl;
  c = 9;//also changes a and d
  cout << a << endl;//9
  *d = 15;// also changes a and c
  cout << a << endl;//15

  delete b;//every time you use "new" you must always "delete" the pointer to prevent memory leaks
  return 0;
}
```


While we have written comments, we'll still go deeper to explain the most important lines:

- `int a = 5` creates a variable `a` which has a value of 5.

- `int *b = new int(7)` makes a pointer `b`, which at its memory location has the value 7.

- `int &c = a` makes a variable `c` which has the same value that `a` has. This means that modifying one of them will modify the other. They are the same value with 2 different names.

- `int *d = &a` makes a pointer `d` which stores the memory location of `a`. This also makes `d` the same as `a` and `c`; however, `d` is a memory location which at the location has the same value as `a` and `c`.

- `cout << a << " " << *b << " " << c << " " <<  *d << endl` outputs `a`, `*b` (which is the value at memory location `b`), `c`, and `*d` (which is the value at memory location `d`).

- `c = 9` changes the values of `a` and the value at memory location `d` to 9.

- `*d = 15` changes the value at memory location `d` to 15, which also changes `a` and `c`.

- `delete b` is the most important line. **Every time you use the keyword new, you must use delete to free up the memory**. Otherwise, that memory will remain allocated to nobody after your program has ended. This is called a memory leak, and the only way to free up such "leaked" memory is by restarting your computer.

To summarize the new syntax of pointers:

1. `int *x` creates a pointer which stores a memory location.

1. `*x` **dereferences** the pointer, allowing you to see the value.

1. `int &x` allows you to pass another variable by reference, i.e., both variables share the same memory location.

1. `&x` gives the memory location of the variable `x`.
