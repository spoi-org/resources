---
draft: false
title: "Linked List"
weight: 17
---

A linked list is a data structure where every element in the list has a value and a pointer to the next element. This makes removing elements at a given position $O(1)$ because you only have to make the element before the erased one point to the element after the erased one. The same is true for inserting an element at a given position.

Linked lists can either be linear or circular. In a linear linked list, the last element points to `nullptr`. In a circular linked list, the last element points back to the first element.

Here's the implementation of a linear linked list:


```cpp
struct Node{
  int val; // the value in the current element
  Node* nxt; // a pointer to the next element
  Node(const int& val = 0, Node* nxt = nullptr){ // constructor
    this->val = val;
    this->nxt = nxt;
  }
};

struct List{
  Node* head;

  List(const int& size = 0, const int& val = 0){ // creating the linked list. The list will have "size" elements filled with val.
    head = new Node();
    Node* cur = head;
    for(int i = 1; i <= size; i++){
      cur->val = val;
      cur = cur->nxt = new Node();
    }
  }

  void insert(Node* pos, const int& val){ // inserts a new node after pos
    Node* nxt = pos->nxt;
    pos->nxt = new Node(val, nxt);
  }

  void erase(Node* pos){ // Erases the next node after pos
    if(pos->nxt == nullptr)
      return;
    Node* nxt = pos->nxt;
    pos->nxt = nxt->nxt;
    delete(nxt);
  }
};
```


Of course, this is a very poor implementation with not much memory safety, leading to memory leaks. Fortunately, C++ has its own implementation of a linked list.

## `std::list`

Here's a code example of how the C++ implementation of a linked list is used:


```cpp
#include <bits/stdc++.h>
using namespace std;

int main(){
  int n;
  cin >> n;

  list<int> l(n, 0);
  for(list<int>::iterator it = l.begin(); it != l.end(); it++){
    int x;
    cin >> x;
    *it = x;
  }

  for(list<int>::iterator it = l.begin(); it != l.end(); it++) // loop to erase every odd element (1-indexed)
    it = l.erase(it);

  for(list<int>::iterator it = l.begin(); it != l.end(); it++)
    l.insert(it, *it - 1); // before each element, insert the value of that element - 1

  for(list<int>::iterator it = l.begin(); it != l.end(); it++)
    cout << *it << " ";

  return 0;
}
```


Sample input:


```
  6
  4 -6 3 8 7 -2
  ```


]

Output:


```
  -5 -6 9 8 -1 -2
  ```


]

As you can see from the code, if you want to store a value, you simply update `*it`. If you want to insert a value before the current iterator, use `l.insert(it, val)`. Lastly, if you want to erase the current iterator, use `l.erase(it)`. `erase()` also returns the position to the next iterator so that you don't invalidate your current iterator.

For the `std::list` documentation, click [here](https://en.cppreference.com/w/cpp/container/list).
