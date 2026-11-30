---
draft: false
title: "Bellman-Ford Algorithm"
weight: 23
---

In many graph problems, you need to find the shortest path from one node to all other nodes. If all edge weights are non-negative, Dijkstra's algorithm solves this in $O((n + m) log n)$ time. However, what if some edges have negative weights?

Consider the following graph:

[

]

If we want to find the shortest path from node 1 to node 4, Dijkstra's algorithm might incorrectly conclude that going through node 2 (total cost $5 + 2 = 7$) is optimal without properly considering the path through node 3 (total cost $-3 + 1 + 2 = 0$). The issue is that Dijkstra assumes once a node is processed, its distance won't improve - but negative edges can violate this assumption.

The *Bellman-Ford algorithm* solves this problem. It can handle negative edge weights and finds the shortest path from a source node to all other nodes in $O(n m)$ time, where $n$ is the number of nodes and $m$ is the number of edges.

## How Bellman-Ford Works

The algorithm is based on a simple idea: if the shortest path from the source to any node uses at most $k$ edges, then we can find all shortest paths using at most $k + 1$ edges by checking if going through any edge improves the distance.

Here's the process:

1. Initialize the distance to the source node as 0 and all other distances as infinity ($infinity$).
2. *Relax* all edges $n - 1$ times. Relaxing an edge $(u, v)$ with weight $w$ means checking if `dist[u] + w < dist[v]`, and if so, updating `dist[v] = dist[u] + w`.
3. After $n - 1$ iterations, all shortest paths will be found (assuming no negative cycles).

Why $n - 1$ iterations? Because the longest simple path (without cycles) in a graph with $n$ nodes has at most $n - 1$ edges. So after $n - 1$ iterations, we've considered all possible shortest paths.

Let's trace through an example. Consider this graph with 5 nodes:

[

]

Starting from node 1, let's trace the distance array after each iteration:

*Initial:* $"dist" = [0, infinity, infinity, infinity, infinity]$

*After iteration 1:*
- Edge (1, 2): $"dist"[2] = min(infinity, 0 + 4) = 4$
- Edge (1, 3): $"dist"[3] = min(infinity, 0 + 2) = 2$
- Other edges don't improve distances yet

$"dist" = [0, 4, 2, infinity, infinity]$

*After iteration 2:*
- Edge (2, 3): $"dist"[3] = min(2, 4 + (-3)) = 1$
- Edge (3, 4): $"dist"[4] = min(infinity, 1 + 2) = 3$
- Edge (3, 5): $"dist"[5] = min(infinity, 1 + 1) = 2$

$"dist" = [0, 4, 1, 3, 2]$

*After iteration 3:*
- Edge (4, 5): $"dist"[5] = min(2, 3 + (-1)) = 2$ (no change)

$"dist" = [0, 4, 1, 3, 2]$

*After iteration 4:*
- No distances improve

The final distances are: node 1 to node 1 is 0, to node 2 is 4, to node 3 is 1, to node 4 is 3, and to node 5 is 2.

## Implementation

Here's the C++ implementation of the Bellman-Ford algorithm:


```cpp
#include <bits/stdc++.h>
using namespace std;

struct Edge {
  int u, v, w;  // edge from u to v with weight w
  Edge(int u, int v, int w) : u(u), v(v), w(w) {}
};

const int INF = 1e9;

int main() {
  int n, m;  // n nodes, m edges
  cin >> n >> m;
  
  vector<Edge> edges;
  for (int i = 0; i < m; i++) {
    int u, v, w;
    cin >> u >> v >> w;
    edges.push_back(Edge(u, v, w));
  }
  
  int source;
  cin >> source;
  
  vector<int> dist(n + 1, INF);
  dist[source] = 0;
  
  // Relax all edges n-1 times
  for (int i = 0; i < n - 1; i++) {
    for (Edge& e : edges) {
      if (dist[e.u] != INF && dist[e.u] + e.w < dist[e.v]) {
        dist[e.v] = dist[e.u] + e.w;
      }
    }
  }
  
  // Print distances
  for (int i = 1; i <= n; i++) {
    if (dist[i] == INF)
      cout << "INF ";
    else
      cout << dist[i] << " ";
  }
  cout << endl;
  
  return 0;
}
```


Sample input:


```
  5 7
  1 2 4
  1 3 2
  2 3 -3
  3 4 2
  3 5 1
  4 5 -1
  2 5 6
  1
  ```


]

Output:


```
  0 4 1 3 2
  ```


]

## Detecting Negative Cycles

A *negative cycle* is a cycle in the graph where the sum of edge weights is negative. If a negative cycle is reachable from the source, there is no shortest path because you can keep going around the cycle to make the distance arbitrarily small.

For example:

[

]

The cycle $1 \rightarrow 2 \rightarrow 3 \rightarrow 1$ has weight $2 + (-3) + 2 = 1 > 0$, but the cycle $2 \rightarrow 3 \rightarrow 1 \rightarrow 2$ has weight $(-3) + 2 + 2 = 1 > 0$. Wait, let me recalculate: if we have edges with weights such that going $1 \rightarrow 2$ (weight 2), $2 \rightarrow 3$ (weight -5), and $3 \rightarrow 1$ (weight 1), the total is $2 + (-5) + 1 = -2$, which is a negative cycle.

Bellman-Ford can detect negative cycles. After $n - 1$ iterations, if we can still improve any distance by relaxing edges, then a negative cycle exists. Here's how to detect it:


```cpp
#include <bits/stdc++.h>
using namespace std;

struct Edge {
  int u, v, w;
  Edge(int u, int v, int w) : u(u), v(v), w(w) {}
};

const int INF = 1e9;

int main() {
  int n, m;
  cin >> n >> m;
  
  vector<Edge> edges;
  for (int i = 0; i < m; i++) {
    int u, v, w;
    cin >> u >> v >> w;
    edges.push_back(Edge(u, v, w));
  }
  
  int source;
  cin >> source;
  
  vector<int> dist(n + 1, INF);
  dist[source] = 0;
  
  // Relax all edges n-1 times
  for (int i = 0; i < n - 1; i++) {
    for (Edge& e : edges) {
      if (dist[e.u] != INF && dist[e.u] + e.w < dist[e.v]) {
        dist[e.v] = dist[e.u] + e.w;
      }
    }
  }
  
  // Check for negative cycles
  bool hasNegativeCycle = false;
  for (Edge& e : edges) {
    if (dist[e.u] != INF && dist[e.u] + e.w < dist[e.v]) {
      hasNegativeCycle = true;
      break;
    }
  }
  
  if (hasNegativeCycle) {
    cout << "Graph contains a negative cycle!" << endl;
  } else {
    for (int i = 1; i <= n; i++) {
      if (dist[i] == INF)
        cout << "INF ";
      else
        cout << dist[i] << " ";
    }
    cout << endl;
  }
  
  return 0;
}
```


Sample input with negative cycle:


```
  3 3
  1 2 2
  2 3 -5
  3 1 1
  1
  ```


]

Output:


```
  Graph contains a negative cycle!
  ```


]

## When to Use Bellman-Ford

Use Bellman-Ford when:
- The graph has negative edge weights
- You need to detect negative cycles
- The graph is small enough that $O(n m)$ complexity is acceptable

Use Dijkstra when:
- All edge weights are non-negative
- You need better time complexity ($O((n + m) log n)$ vs $O(n m)$)

## SPFA Optimization

The *Shortest Path Faster Algorithm (SPFA)* is an optimization of Bellman-Ford that often runs faster in practice, though its worst-case complexity is still $O(n m)$.

The idea is simple: instead of relaxing all edges in every iteration, only relax edges coming from nodes whose distances were updated in the previous iteration. This is done using a queue.


```cpp
#include <bits/stdc++.h>
using namespace std;

const int INF = 1e9;

int main() {
  int n, m;
  cin >> n >> m;
  
  vector<vector<pair<int, int>>> adj(n + 1);  // adj[u] = {(v, w)}
  
  for (int i = 0; i < m; i++) {
    int u, v, w;
    cin >> u >> v >> w;
    adj[u].push_back({v, w});
  }
  
  int source;
  cin >> source;
  
  vector<int> dist(n + 1, INF);
  vector<bool> inQueue(n + 1, false);
  queue<int> q;
  
  dist[source] = 0;
  q.push(source);
  inQueue[source] = true;
  
  while (!q.empty()) {
    int u = q.front();
    q.pop();
    inQueue[u] = false;
    
    for (auto [v, w] : adj[u]) {
      if (dist[u] + w < dist[v]) {
        dist[v] = dist[u] + w;
        if (!inQueue[v]) {
          q.push(v);
          inQueue[v] = true;
        }
      }
    }
  }
  
  for (int i = 1; i <= n; i++) {
    if (dist[i] == INF)
      cout << "INF ";
    else
      cout << dist[i] << " ";
  }
  cout << endl;
  
  return 0;
}
```


SPFA can also detect negative cycles by counting how many times each node is added to the queue. If any node is added more than $n - 1$ times, a negative cycle exists.

The average case complexity of SPFA is often $O(m)$, making it much faster than standard Bellman-Ford for most graphs, though it can still degrade to $O(n m)$ in worst cases (particularly on specially constructed adversarial graphs).
