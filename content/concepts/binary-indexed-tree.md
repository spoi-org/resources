---
draft: false
title: "Binary Indexed Tree"
weight: 16
---

Let's say for the question in the previous section, we not only want the ability to find the sum in a given range, but we also want to update an element in the array. This means that we need to be able to both change values in the array and output the sum in any given range quickly.

Our earlier approach of maintaining a prefix sum fails because, even though we can output the sum of elements in a range in $O(1)$, if we change even a single value, the time it takes to regenerate the whole array is amortized $O(n)$. For the constraints of $n <= 2 \times 10^5, q <= 2 \times 10^5$, this is too slow.

There is a data structure that can help us do updates and sums in $O(log(n))$. This is called a *binary indexed tree (BIT)* or a *Fenwick tree*. In a Fenwick tree, each element is 1-indexed. The $i$th value in the Fenwick tree stores the sum of all elements in the original array from $i - "LSSB"(i) + 1$ to $i$ (see @lssb for the meaning of LSSB).

To understand this better, let's look at the array from our previous example and the Fenwick tree that's constructed from the array.

$
  arrayToMath(arr2)
$

/*
  while x < fenw.len() {
    fenw.at(x) = fenw.at(x) + k
    x = x + x.bit-and(-x)
  }
}

  let ans = 0
  while x > 0 {
    ans = ans + fenw.at(x)
    x =  x - x.bit-and(-x)
  }
  ans
}

  fenw.push(0)

  let i = 0
  while i <= arr2.len(){
    fenw.push(0)
    i = i + 1
  }

  i = 0
  while i < arr2.len(){
    add(i + 1, arr2.at(i))
    i = i + 1
  }
}
*/

  fenw.push(0)
  i = i + 1
}

  let x = i + 1
  while x < fenw.len() {
    fenw.at(x) = fenw.at(x) + arr2.at(i)
    x = x + x.bit-and(-x)
  }
  i = i + 1
}

[

]

Note that the values in a Fenwick tree are 1-indexed, so there will be an empty element at `fenw[0]`.

Hopefully the image makes it clearer how data is stored. The reason for storing data like this is that if you want to add a value to one element in the original array, you only need to update $O(log n)$ values in the Fenwick tree. After doing this, you can find the sum in $O(log n)$. Say we wish to add #val to the #str(idx1)th index (1-indexed); we only need to update the
  str(i) + "th"
  if i + i.bit-and(-i) <= fenw.len() {
    ", "
  }
  i = i + i.bit-and(-i)
}
index. If you now want to compute the prefix sum of the array from index #idx2, you only need to add the values in the
  str(i) + "th"
  if i - i.bit-and(-i) > 0 {
    ", "
  }
  i = i - i.bit-and(-i)
}
index.

Here's a diagram to illustrate the changes:

Add #val to the #str(idx1)th index:

[

]

Prefix sum at the #str(idx2)th index:

[

]

If you can calculate the prefix sum at some index $i$ in $O(log n)$, you can then do `sum(b) - sum(a - 1)` to find the sum of numbers in the subarray from `a` to `b`.

Here's the code for the Fenwick tree implementation:


```cpp
#include <bits/stdc++.h>
using namespace std;

int n;
vector<int> fenw;

void add(int x, int k) {
  for (; x <= n; x += x & -x)  // x & -x is the LSSB(x)
    fenw[x] += k;
}

int sum(int x) {
  int ans = 0;
  for (; x > 0; x -= x & -x)  // x & -x is the LSSB(x)
    ans += fenw[x];
  return ans;
}

int sum(int a, int b) {
  return sum(b) - sum(a - 1);
}

int main() {
  int q;
  cin >> n >> q;
  fenw.resize(n + 1, 0);
  for (int i = 1; i <= n; i++) {
    int x;
    cin >> x;
    add(i, x);
  }

  for (int i = 0; i < q; i++) {
    int t;
    cin >> t;
    if (t == 1) {  // addition queries
      int x, k;
      cin >> x >> k;
      add(x, k);
    }
    else if (t == 2) {  // range sum queries
      int a, b;
      cin >> a >> b;
      int ans = sum(a, b);
      cout << sum(a, b) << endl;
    }
  }
  return 0;
}
```


Sample input:


```
  8 6
  5 -6 4 3 12 6 -7 -3
  2 4 7
  1 5 4
  2 4 7
  2 1 3
  1 3 -8
  2 2 7
  ```


]

Output:


```
  14
  18
  3
  8
  ```


]

## Fenwick Trees as Indexed Sets

A Fenwick tree can also be used as an indexed set. In @set, a set was explained to be a data structure that lets you insert, find, and erase elements in $O(log n)$ time. It is also sorted and contains unique elements. However, it's not possible to simply access the 2nd, 5th, or 12th value in a set unless you iterate all the way from the beginning to that position. That makes accessing elements at a specific index $O(n)$.

If you also want to be able to access elements at specific indexes in a set, you can use a Fenwick tree as a frequency table. This means that at `fenw[x]`, you store the number of times element `x` occurs in your original data. Of course, `fenw[x]` will actually store the sum of frequencies from `x - LSSB(x) + 1` to `x`, but you get the point. This makes it sorted by default because it describes how many times 1 appears, followed by how many times 2 appears, and so on.

Now if you want to add an element `a` to the set, you simply do `add(a, 1)` in the Fenwick tree to increase its frequency by 1. If you want to remove an element `b`, you do `add(b, -1)` to decrease its frequency by 1. If you want to find the index of the last occurrence of an element `c`, do `sum(c)`. If you want to find the index of the first occurrence of `c`, do `sum(c - 1) + 1`. And finally, the main difference is the ability to find what element is at position `i`. This requires a new function.

Here's the code for the search function:


```cpp
int search(int idx){
  int ans = 0;

  for(int k = floor(log2(n)); k >= 0; k--){ // go through the powers of 2
    if(ans + (1 << k) <= n && fenw[ans + (1 << k)] < idx){ // this element is before idx
      ans += 1 << k; // update the answer
      idx -= fenw[ans]; // account for all indices up to fenw[ans]
    }
  }

  return ans + 1; // ans was the value that was before idx, so one value ahead is at idx
}
```


In the code of the search function, you start with `k = floor(log2(n))` where $2^k$ is the largest power of 2 less than or equal to $n$. Then for each value, you check to see if its index (`fenw[ans + (1 << k)]`) is less than `idx`. If it is, you add $2^k$ to the answer and then subtract `idx` by the indexes covered (`fenw[ans]`).

Since `ans` stores the number that is definitely before the index, `ans + 1` tells you what number is exactly at `idx`. The reason why you can't find the index directly is because the Fenwick tree frequency table can have multiple of the same numbers, so you can't guarantee that you will find what value is at your exact `idx`.

Finally, there is one more thing required to make a Fenwick tree useful as an indexed set. A normal set's size is based on the amount of input $n$, which makes its space complexity $O(n)$. However, a Fenwick tree is built on the frequency table of the data, which makes it have a space complexity of $O(a)$ where $a$ is the largest input. Usually $n <= 2 \times 10^5$, however $a$ can be as large as $10^9$! This would require around *30 gigabytes* of data, which is way past the memory limits of a question. The solution to this problem is to do *index compression*. Because the amount of data is going to be small, we simply remap all the large numbers down to smaller numbers.

For example, say you have the following array:

$
$

If we were to store this array as an indexed set, it would require the storage of 10 + 1 (because 1-indexed) `int`s of storage. Notice that there are only 5 unique numbers in this entire vector $(2, 3, 4, 5, 10)$. If we were to reassign these numbers to just $(1, 2, 3, 4, 5)$, our indexed set would only take 5 + 1 (because 1-indexed) `int`s of memory. This technique is called *index compression*.

## Index Compression

To perform index compression, you need to sort the original vector of values stored in a different vector. Let's call this other vector `comp`. Then remove all the duplicate elements from `comp`. Then to compress the indices, find at what index values from the original vector appear in `comp`. This can be done efficiently with `lower_bound()` because `comp` is sorted. For the above example, `comp` would look like:

[
]

Because of `comp`, #comp.at(0) will get mapped to $0 + 1 = 1$ (because 1-indexing for the Fenwick tree), #comp.at(1) gets mapped to $1 + 1 = 2$, and so on.

Here's the code for the implementation of index compression:


```cpp
#include <bits/stdc++.h>
using namespace std;

int main(){
  int n;
  cin >> n;
  vector<int> v(n);
  for(int i = 0; i < n; i++)
    cin >> v[i];

  vector<int> comp = v;
  sort(comp.begin(), comp.end());
  comp.erase(unique(comp.begin(), comp.end()), comp.end());

  for(int i = 0; i < n; i++)
    v[i] = lower_bound(comp.begin(), comp.end(), v[i]) - comp.begin() + 1;
    // lower_bound - comp.begin() gives you the index and +1 makes it 1-indexed

  return 0;
}
```


Sample Input:


```
3 10 4 5 2 2
```


Output:


```
2 5 3 4 1 1
```


The code uses the `std::unique()` function, which in a sorted vector, moves all duplicate elements to the end and returns a pointer at the start of the duplicate elements. We then use this pointer and erase all the duplicate elements till the end to generate `comp` correctly.

To compress all the values in `v`, we get an iterator to their position in `comp` using `lower_bound()` and then subtract it with `comp.begin()` to get its position (0-indexed). We then add 1 to get the compressed value such that it is 1-indexed.

Here's a code that fully summarizes the process of an indexed set:


```cpp
#include <bits/stdc++.h>
using namespace std;

int n;
vector<int> fenw;

void add(int x, int k){
  for(; x <= n; x += x & -x) // x & -x is the LSSB(x)
    fenw[x] += k;
}

int sum(int x){
  int ans = 0;
  for(; x > 0; x -= x & -x) // x & -x is the LSSB(x)
    ans += fenw[x];
  return ans;
}

int sum(int a, int b){
  return sum(b) - sum(a - 1);
}

int search(int idx){
  int ans = 0;

  for(int k = floor(log2(n)); k >= 0; k--){ // go through the powers of 2
    if(ans + (1 << k) <= n && fenw[ans + (1 << k)] < idx){ // this element is before idx
      ans += 1 << k; // update the answer
      idx -= fenw[ans]; // account for all indices up to fenw[ans]
    }
  }

  return ans + 1; // ans was the value before idx, so one value ahead is at idx
}

int main(){
  int n;
  cin >> n;
  vector<int> v(n);
  for(int i = 0; i < n; i++)
    cin >> v[i];

  vector<int> comp = v;
  sort(comp.begin(), comp.end());
  comp.erase(unique(comp.begin(), comp.end()), comp.end());

  for(int i = 0; i < n; i++)
    v[i] = lower_bound(comp.begin(), comp.end(), v[i]) - comp.begin() + 1;

  fenw.resize(comp.size() + 1);
  n = comp.size();

  for(int i = 0; i < v.size(); i++)
    add(v[i], 1);

  // Now the fenw vector is fully ready to behave as an indexed set

  return 0;
}
```

