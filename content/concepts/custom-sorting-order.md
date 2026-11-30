---
draft: false
title: "Custom Sorting Order"
weight: 8
---

Say you wish to sort a vector in descending order, or you have something more complicated in mind. The `sort()` function has an extra parameter to supply your own sorting order.


```cpp
#include <bits/stdc++.h>
using namespace std;

int main(){

  int arr[] = {3,4,6,2,5,1};
  vector<int> v = {6,2,4,5,1,3};

  sort(arr, arr+6, greater<int>());//Sorts the array {6,5,4,3,2,1}
  sort(v.begin(), v.end(), greater<int>());//Sorts the vector {6,5,4,3,2,1}

  return 0;
}
```


The `greater<int>()` function returns true when, for the two inputs `a` and `b`, `a > b`. Using sort this way ensures that all elements make your comparator function `true`.

Let's say you want to sort a `vector<pair<int,int>>` such that the second element is sorted in ascending order, and only if they are equal are the first elements sorted in descending order. Here's how you could go about it—this will also demonstrate how to use lambda expressions:


```cpp
#include <bits/stdc++.h>
using namespace std;

int main(){

  int n;
  cin >> n;
  vector<pair<int,int>> v(n);
  for(int i = 0; i < n; i++)
    cin >> v[i].first >> v[i].second;

  sort(v.begin(), v.end(), [](const pair<int,int> &a, const pair<int,int> &b){
    return a.second < b.second || (a.second == b.second && a.first > b.first);
  });

  return 0;
}
```


//TODO: Write about merge sort.
