---
draft: false
title: "Permutations"
weight: 9
---

Let's say you are given a string, and you wish to list out all possible permutations of the string. For instance, `"abcde"`.

You could probably write out all 5! = 120 possibilities on your own, but what rule could you use to make a computer do it? Try listing the permutations yourself and see if you come up with something before reading onwards.

Alright, here's the method:

Let's first list out the permutations of a string of length 3, `"abc"`:

- `"abc"`
- `"acb"`
- `"bac"`
- `"bca"`
- `"cab"`
- `"cba"`

As you can see, we went through all permutations starting from the string sorted in ascending order and then to descending order.

To then go from one permutation to the next, there are 3 steps:

1. Scan from right to left. The first position where you find the current element less than the next one (`str[i] < str[i+1]`) is the pivot.

2. Swap the element at the pivot with its upper bound to the right of it (See [lower and upper bound](/techniques/binary-search/stl/)).

3. Reverse all elements after the pivot.

Try this out with your letter sequence, and you'll see that this is probably what you do intuitively without realizing it.

**Here's the code for that algorithm:**


```cpp
#include <bits/stdc++.h>
using namespace std;

bool permute(string &str){
  for(int i = str.length() - 2; i >= 0; i--){
    if(str[i] < str[i + 1]){//pivot finding

      //finds the lower bound of element at pivot.
      int lb_idx = lower_bound(str.begin() + (i + 1), str.end(), str[i], greater<int>()) - 1 - str.begin();

      //swaps the lb and the element at the pivot
      swap(str[i], str[lb_idx]);

      //reverses the elements after the pivot
      reverse(str.begin() + (i + 1), str.end());

      //successfully produced the next permutation
      return true;
    }
  }

  return false; // failed to produce the next permutation. This happens when the string is in descending order because that's the last permutation.
}

int main(){

  string str = "abcd";

  do {
    cout << str << endl;
  } while(permute(str));

  return 0;
}
```


## `next_permutation()`

Fortunately for you, C++ already has a function that generates the next permutation!

Here's the same code we wrote above but using `next_permutation()`:


```cpp
#include <bits/stdc++.h>
using namespace std;

int main(){
  string str = "abcd";

  do {
    cout << str << endl;
  } while(next_permutation(str.begin(), str.end()));

  return 0;
}
```

