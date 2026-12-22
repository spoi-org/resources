---
draft: false
title: "Recursion"
weight: 5
---

Recursion is the concept of calling some function inside of itself. It forms the foundation for many algorithms, including backtracking (see [Backtracking](/concepts/backtracking/)) and dynamic programming with memoization (see [Dynamic Programming](/techniques/dynamic-programming/)). Say we want to compute the factorial of a number $n$. We can do:


```cpp
#include <bits/stdc++.h>
using namespace std;

int fact(int n){
  if(n == 1) //base case
    return 1;
  return n * fact(n - 1);//recursion
}

int main(){
  int n;
  cin >> n;
  cout << fact(n) << endl;

  return 0;
}
```


Every recursive algorithm has 2 main things:

1. A base case: some failure point at which you must return a known value. In this code it was $n = 1$, and we returned $1$ for that base case. You can always have multiple base cases if necessary.

1. Recursion: this is the part where you call the original function on a smaller problem than the original. In this case we call `fact(n-1)` and then multiply it by `n` to get `fact(n)`.

Fun fact: It's proven that any recursive function can be written with a loop! Loops are more efficient than recursion, so if it is easier to write a loop, you should. However, some programs are too hard to convert to loops, so you should stick to recursion.
