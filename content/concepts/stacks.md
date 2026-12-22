---
draft: false
title: "Stacks"
weight: 20
---

A stack is a data structure in C++ which has the following properties:

1. A new element can be added to the top of a stack in $O(1)$ time.
1. The top element can be accessed in $O(1)$ time.
1. The top element can be removed in $O(1)$ time.
1. Elements follow the Last In First Out (LIFO) principle.
1. You can only access the most recently added element.

Here's a quick problem whose solution will explain how to use stacks:

Accept numbers from a user and push them onto a stack. Then process queries where you either add a new number to the stack or remove the top number and print it. At the end, print all remaining elements in the stack from top to bottom.

Solution:


```cpp
#include <bits/stdc++.h>
using namespace std;

int main(){

  int n, q;
  cin >> n >> q;
  stack<int> st;

  for(int i = 0; i < n; i++){
    int x;
    cin >> x;
    st.push(x);//Pushes a value onto the top of the stack.
  }

  for(int i = 0; i < q; i++){
    int type;
    cin >> type;
    if(type == 1){
      int x;
      cin >> x;
      st.push(x);//Adds x to the top of the stack
    }
    else if(type == 2 && !st.empty()){
      cout << st.top() << endl;//st.top() returns the top element
      st.pop();//st.pop() removes the top element
    }
  }

  while(!st.empty()){
    cout << st.top() << " ";
    st.pop();
  }
  return 0;
}
```


In the solution, we can see that:
- `st.push(x)` pushes `x` onto the top of the stack `st`. This operation adds the element to the very top.
- `st.top()` returns the element at the top of `st`. This does not remove the element, just accesses it.
- `st.pop()` removes the top element from `st`. Note that `pop()` does not return anything—you must use `top()` first if you want the value.
- `st.empty()` returns `true` if the stack is empty, `false` otherwise.

Finally, we end up printing all values that are currently in `st` from top to bottom. Notice that we must keep calling `pop()` to remove elements as we go, since we can only access the top element at any given time.

## Common Use Cases

Stacks are particularly useful for:

- **Reversing elements**: Since stacks follow LIFO, pushing elements and then popping them gives you the reverse order.
- **Balanced parentheses**: Push opening brackets onto the stack and pop when you encounter closing brackets.
- **Function call tracking**: The system uses a call stack to keep track of function calls and returns.
- **Depth-First Search (DFS)**: Stacks can be used to implement DFS traversal in graphs and trees.

## Size and Empty Check

Before accessing or removing elements from a stack, it's important to check if it's empty:


```cpp
if(!st.empty()){
  int x = st.top();
  st.pop();
}
```


You can also get the size of the stack using `st.size()`, which returns the number of elements currently in the stack in $O(1)$ time.

## Stack vs Vector

You might wonder why you'd use a stack when you could just use a vector and always access/modify the last element using `back()` and `pop_back()`.

The answer is that stacks provide a cleaner interface when you only need LIFO behavior. They prevent accidental access to middle elements and make your code's intent clearer. However, if you need to access elements other than the top, you should use a vector or deque instead.

## Example: Balanced Parentheses

Here's a classic problem that demonstrates the power of stacks:


```cpp
bool isBalanced(string s){
  stack<char> st;
  
  for(char c : s){
    if(c == '(' || c == '{' || c == '['){
      st.push(c);
    }
    else{
      if(st.empty()) return false;
      
      char top = st.top();
      st.pop();
      
      if(c == ')' && top != '(') return false;
      if(c == '}' && top != '{') return false;
      if(c == ']' && top != '[') return false;
    }
  }
  
  return st.empty();
}
```


This function checks if parentheses, braces, and brackets are properly balanced in a string by using a stack to match opening and closing symbols.

## Important Notes

- Unlike vectors, stacks do not support iteration. You cannot use a loop to go through all elements without removing them.
- Always check if a stack is empty before calling `top()` or `pop()` to avoid runtime errors.
