---
draft: false
title: "Bitmask"
weight: 15
---

Bitmasking is the technique of using the binary representation of numbers to represent subsets of a set. Let's look at a problem which can be solved using bitmasks.

Say you're given an array and want to return all possible subsets of that array. Here's the code on how to do that, and then we'll go through it:


```cpp
#include <bits/stdc++.h>
using namespace std;

int main() {
  int n = 3;
  vector<int> v = {5, 4, 7};

  // mask takes all values from 0 to 2^n - 1
  for (int mask = 0; mask < (1 << n); mask++) {
    cout << "{ ";

    for (int i = 0; i < n; i++) {
      // checking if the ith bit of the mask is 1
      if (mask & (1 << i))
        cout << v[i] << " ";
    }

    cout << "}" << endl;
  }

  return 0;
}
```


In the code, the variable `mask` goes through all subsets, where each subset is numbered from 0 to $2^n-1$. In this case $n = 3$, so `mask` goes from 0 to 7. Then for each value of mask, you output all the elements `v[i]` where the `i`th bit (from right to left) is true. This will generate the following output:


```
{ }
{ 5 }
{ 4 }
{ 5 4 }
{ 7 }
{ 5 7 }
{ 4 7 }
{ 5 4 7 }
```

