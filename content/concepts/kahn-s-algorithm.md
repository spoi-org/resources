---
draft: false
title: "Kahn's Algorithm"
weight: 30
---

Kahn's Algorithm is a BFS-based method to find a topological sort of a DAG. The algorithm works by repeatedly removing vertices with no incoming edges.

The key idea is simple:
1. Find all vertices with no incoming edges (in-degree = 0). These can be done first since they don't depend on anything.
1. Remove these vertices and all their outgoing edges from the graph.
1. Repeat until all vertices are removed.

Here's how it works step by step for this graph:


```
    1 → 2 → 4
    ↓   ↓
    3 → 5
```


*Step 1:* Calculate in-degrees for all vertices.
- Vertex 1: in-degree = 0
- Vertex 2: in-degree = 1 (from 1)
- Vertex 3: in-degree = 1 (from 1)
- Vertex 4: in-degree = 1 (from 2)
- Vertex 5: in-degree = 2 (from 2 and 3)

*Step 2:* Start with vertex 1 (in-degree = 0). Add it to our result and reduce the in-degree of its neighbors (2 and 3).
- Result: [1]
- New in-degrees: 2→0, 3→0, 4→1, 5→2

*Step 3:* Now vertices 2 and 3 have in-degree 0. We can process them in any order. Let's process 2 first.
- Result: [1, 2]
- New in-degrees: 3→0, 4→0, 5→1

*Step 4:* Process vertex 4 (in-degree = 0).
- Result: [1, 2, 4]
- New in-degrees: 3→0, 5→1

*Step 5:* Process vertex 3 (in-degree = 0).
- Result: [1, 2, 4, 3]
- New in-degrees: 5→0

*Step 6:* Process vertex 5 (in-degree = 0).
- Result: [1, 2, 4, 3, 5]

The final topological order is: $1, 2, 4, 3, 5$

## Implementation

Here's the complete implementation of Kahn's Algorithm:


```cpp
#include <bits/stdc++.h>
using namespace std;

int main(){
  int n, m; // n = number of vertices, m = number of edges
  cin >> n >> m;
  
  vector<vector<int>> adj(n + 1); // adjacency list (1-indexed)
  vector<int> indegree(n + 1, 0); // in-degree of each vertex
  
  // Read the edges
  for(int i = 0; i < m; i++){
    int u, v;
    cin >> u >> v; // edge from u to v
    adj[u].push_back(v);
    indegree[v]++; // v has one more incoming edge
  }
  
  // Queue for BFS - start with all vertices that have in-degree 0
  queue<int> q;
  for(int i = 1; i <= n; i++){
    if(indegree[i] == 0){
      q.push(i);
    }
  }
  
  vector<int> topo_sort; // stores the topological order
  
  // Process vertices in BFS order
  while(!q.empty()){
    int u = q.front();
    q.pop();
    
    topo_sort.push_back(u);
    
    // Reduce in-degree of all neighbors
    for(int v : adj[u]){
      indegree[v]--;
      // If in-degree becomes 0, add to queue
      if(indegree[v] == 0){
        q.push(v);
      }
    }
  }
  
  // Check if topological sort is valid
  if(topo_sort.size() != n){
    cout << "Graph has a cycle! Topological sort doesn't exist." << endl;
  }
  else{
    cout << "Topological Sort: ";
    for(int x : topo_sort){
      cout << x << " ";
    }
    cout << endl;
  }
  
  return 0;
}
```


Sample input:


```
5 6
1 2
1 3
2 4
2 5
3 5
4 5
```


This represents the graph:


```
    1 → 2 → 4
    ↓   ↓   ↓
    3 → 5 ← 5
```


Output:


```
Topological Sort: 1 2 3 4 5
```


Note that `1 2 4 3 5` and `1 3 2 4 5` would also be valid topological sorts for this graph.

## Time and Space Complexity

The time complexity of Kahn's Algorithm is $O(V + E)$ where $V$ is the number of vertices and $E$ is the number of edges. This is because:
- We visit each vertex exactly once when we pop it from the queue.
- We examine each edge exactly once when processing its source vertex.

The space complexity is $O(V + E)$ for storing the adjacency list and $O(V)$ for the queue and in-degree array.

## Detecting Cycles

One very useful property of Kahn's Algorithm is that it can detect cycles. If at the end of the algorithm `topo_sort.size() != n`, it means some vertices were never added to the result. This happens when there's a cycle preventing those vertices from ever having in-degree 0.

Here's an example with a cycle:

Sample input:


```
3 3
1 2
2 3
3 1
```


This creates a cycle: $1 \rightarrow 2 \rightarrow 3 \rightarrow 1$

Output:


```
Graph has a cycle! Topological sort doesn't exist.
```


## Practical Problem: Course Schedule

*Problem:* You are given $n$ courses labeled from $1$ to $n$ and $m$ prerequisite pairs. Each pair $(u, v)$ means you must complete course $u$ before taking course $v$. Determine if it's possible to complete all courses, and if so, print a valid order.

*Solution:*

This is exactly a topological sort problem! The courses are vertices, and prerequisites are directed edges. We use Kahn's Algorithm to:
1. Check if a valid order exists (no cycles)
2. Find a valid order if one exists


```cpp
#include <bits/stdc++.h>
using namespace std;

int main(){
  int n, m;
  cin >> n >> m;
  
  vector<vector<int>> adj(n + 1);
  vector<int> indegree(n + 1, 0);
  
  for(int i = 0; i < m; i++){
    int u, v;
    cin >> u >> v; // must complete u before v
    adj[u].push_back(v);
    indegree[v]++;
  }
  
  queue<int> q;
  for(int i = 1; i <= n; i++){
    if(indegree[i] == 0){
      q.push(i);
    }
  }
  
  vector<int> order;
  
  while(!q.empty()){
    int u = q.front();
    q.pop();
    order.push_back(u);
    
    for(int v : adj[u]){
      indegree[v]--;
      if(indegree[v] == 0){
        q.push(v);
      }
    }
  }
  
  if(order.size() != n){
    cout << "Impossible! There is a circular dependency." << endl;
  }
  else{
    cout << "Possible! Valid course order: ";
    for(int course : order){
      cout << course << " ";
    }
    cout << endl;
  }
  
  return 0;
}
```


Sample input:


```
6 7
1 2
1 3
2 4
3 4
4 5
3 6
6 5
```


This represents:


```
Course 1 (prerequisite for 2 and 3)
   ├→ Course 2 → Course 4 → Course 5
   └→ Course 3 → Course 4
        └→ Course 6 → Course 5
```


Output:


```
Possible! Valid course order: 1 2 3 4 6 5
```


Sample input with cycle:


```
3 3
1 2
2 3
3 1
```


Output:


```
Impossible! There is a circular dependency.
```


## Comparing Kahn's Algorithm with DFS-based Topological Sort

While Kahn's Algorithm uses BFS and in-degrees, there's also a DFS-based approach to topological sort. Here's a quick comparison:

*Kahn's Algorithm (BFS):*
- Uses in-degrees and a queue
- Naturally detects cycles (when not all vertices are processed)
- Returns one valid topological order
- Generally easier to understand for beginners

*DFS-based approach:*
- Uses recursion and post-order traversal
- Also detects cycles (using a "visiting" state)
- Can return the topological order in reverse
- More commonly used in competitive programming

Both have $O(V + E)$ time complexity, so the choice often comes down to personal preference and the specific requirements of the problem.

For the `std::queue` documentation used in this algorithm, click [here](https://en.cppreference.com/w/cpp/container/queue).
