---
draft: false
title: "Queue"
weight: 18
---

A **queue** behaves very similarly to a queue in real life. Say you wish to buy tickets for a movie. You must first join the back of the queue, then the people who joined before you must all receive their tickets before you can buy your own ticket and leave the front of the queue.

In C++, joining the queue is called **pushing** an element into the queue. Leaving the front of the queue is called being **popped** from the queue.

The data structure of a **queue** has already been implemented in C++ as `std::queue`.

Some of the operations a `queue` supports are:

1. `push()` adds an element to the back of the queue in $O(1)$ time.
1. `pop()` removes the element from the front of the queue in $O(1)$ time.
1. `front()` gets the value of the element at the front without removing it in $O(1)$ time.

Let's look at a practical problem that demonstrates how queues work:

**Problem:** You are managing a ticket counter. People arrive and join the queue. Every person has a name and the number of tickets they want. Process each person in the order they arrived, and print their information when serving them.

**Solution:**


```cpp
#include <bits/stdc++.h>
using namespace std;

struct Person{
  string name;
  int tickets;

  Person(); // default constructor

  Person(string name, int tickets){
    this->name = name;
    this->tickets = tickets;
  }
};

int main(){
  int n;
  cin >> n;

  queue<Person> q;

  // Adding people to the queue
  for(int i = 0; i < n; i++){
    string name;
    int tickets;
    cin >> name >> tickets;

    q.push(Person(name, tickets)); // Add person to the back of the queue
  }

  cout << "Serving customers:" << endl;

  // Process the queue
  while(!q.empty()){ // While the queue is not empty
    Person cur = q.front(); // Get the person at the front
    q.pop(); // Remove them from the queue

    cout << "Serving " << cur.name << " " << cur.tickets;
    if(cur.tickets == 1)
      cout << " ticket." << endl;
    else
      cout << " tickets." << endl;
  }

  return 0;
}
```


Sample input:


```
  5
  Alice 2
  Bob 1
  Charlie 3
  Diana 2
  Eve 1
  ```


Output:


```
  Serving customers:
  Serving Alice 2 tickets.
  Serving Bob 1 ticket.
  Serving Charlie 3 tickets.
  Serving Diana 2 tickets.
  Serving Eve 1 ticket.
  ```


As you can see, the people are served in exactly the same order they joined the queue. Alice joined first, so she was served first, and Eve joined last, so she was served last.

While this example could have been achieved with a `vector`, you'll find that there are better uses for queues in the graph algorithm section.

For the `std::queue` documentation, click [here](https://en.cppreference.com/w/cpp/container/queue).
