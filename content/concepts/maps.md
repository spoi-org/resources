---
draft: false
title: "Maps"
weight: 19
---

A map is a key-value data structure similar to a set (see [Sets](/getting-started/built-in/set/)), but storing pairs instead of single values. Maps are used in Subarray Sums II and many counting problems.

A map is a data structure in C++ which has the following properties:

1. A new key-value pair can be added to a map in $O(log n)$ time.
1. A value can be accessed using its key in $O(log n)$ time.
1. A key-value pair can be removed in $O(log n)$ time.
1. All keys are sorted in ascending order.
1. All keys in a map are unique.

Here's a quick problem whose solution will explain how to use maps:

Accept student names and their scores from a user. Then accept queries for student names and print their scores if they exist; otherwise, print `NOT FOUND`. After processing all queries, print all students and their scores in alphabetical order by name.

Solution:


```cpp
#include <bits/stdc++.h>
using namespace std;

int main(){

  int n, q;
  cin >> n >> q;
  map<string, int> m;

  for(int i = 0; i < n; i++){
    string name;
    int score;
    cin >> name >> score;
    m[name] = score;//Inserts or updates the key-value pair.
  }

  for(int i = 0; i < q; i++){
    string name;
    cin >> name;
    if(m.find(name) != m.end()){//m.find(name) returns the position of the key in the map.
      cout << m[name] << endl;
    }
    else
      cout << "NOT FOUND" << endl;
  }

  for(map<string, int>::iterator it = m.begin(); it != m.end(); it++){
    cout << it->first << " " << it->second << endl;
  }
  return 0;
}
```


In the solution, we can see that:
- `m[key] = value` inserts or updates the key-value pair in the map `m`. This will ensure that `m` remains sorted by key by inserting it into the correct place.
- `m.find(key)` returns the position of `key` in `m`. If `key` doesn't exist, it will return `m.end()`, which is a pointer at one place past the position of the last element in the map.
- `m.erase(key)` removes the key-value pair with the specified `key` from `m`.

Finally, we end up printing all key-value pairs that are currently in `m`. However, you may notice that instead of the traditional loop with a variable `i` that increases, we're using a `map<string, int>::iterator`. An iterator is simply a pointer that is used to go over a data structure that is not traditionally indexed. When iterating through a map, each iterator points to a pair, where `it->first` is the key and `it->second` is the value.

## Important Note on Accessing Keys

When you use `m[key]`, if the key doesn't exist in the map, it will automatically create an entry with that key and a default value (0 for integers, empty string for strings, etc.). This can sometimes lead to unintended behavior.

If you want to check if a key exists without creating it, always use `m.find(key) != m.end()` instead of just accessing `m[key]`.

## `lower_bound` and `upper_bound`

Just like sets, maps have their own implementation of `lower_bound()` and `upper_bound()` that work in $O(log n)$ time.

If you have a `map<int, int> m`, then:
- `m.lower_bound(t)` will return an iterator to the first key-value pair whose key is not less than `t`
- `m.upper_bound(t)` will return an iterator to the first key-value pair whose key is greater than `t`

## `multimap`

A `multimap` is exactly like a map except that it can store multiple values for the same key, whereas a `map` does not allow duplicate keys.

The syntax for using a `multimap` is similar to a `map`—just write `multimap` instead of `map`. However, note that you cannot use the `[]` operator with `multimap` since a key can have multiple values. Instead, you must use `insert()` and `find()`.

## `unordered_map`

An `unordered_map` works a bit differently than a map. It supports the following operations:

- A new key-value pair can be added to an `unordered_map` in $O(1)$ time.
- A value can be accessed using its key in $O(1)$ time.
- A key-value pair can be removed in $O(1)$ time.
- The order of keys is random.
- All keys in an `unordered_map` are unique.

Notice how it's almost identical to a map other than the fact that it's faster, with the downside of no sorted order.

This looks as if it would be useful to use an `unordered_map` instead of a `map` if you just want to store and retrieve values by keys, due to their $O(1)$ versus the much slower $O(log n)$.

However, this $O(1)$ is not guaranteed, and for large test cases that you may expect during questions, it usually ends up being the much worse $O(n)$, which will lead to a Time Limit Exceeded (TLE).

*This is why you should always use a `map` over an `unordered_map`, even if you don't care about the sorting order.*

## `unordered_multimap`

Again, it's the same as an `unordered_map` except that it can store multiple values for the same key.

This also has $O(1)$ operations with the caveat that its worst case is $O(n)$. So you should use `multimap` over `unordered_multimap`.
