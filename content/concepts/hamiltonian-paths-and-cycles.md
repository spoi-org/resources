---
draft: false
title: "Hamiltonian Paths and Cycles"
weight: 33
---

A *Hamiltonian path* is a path in a graph that visits every vertex exactly once. Similarly, a *Hamiltonian cycle* is a cycle that visits every vertex exactly once and returns to the starting vertex. Unlike Eulerian paths (which visit every edge exactly once), Hamiltonian paths focus on visiting every vertex.

Finding whether a Hamiltonian path or cycle exists in a graph is an NP-complete problem, meaning there's no known polynomial-time algorithm that works for all cases. However, for small graphs (typically $n <= 20$), we can use various algorithms to find Hamiltonian paths efficiently enough for competitive programming.

## Understanding Hamiltonian Paths

Let's look at some examples to understand the concept better:

[
    *Example 1: Graph with Hamiltonian Path*

    Hamiltonian Path: 1 → 4 → 2 → 5 → 3
  ]
]

[
    *Example 2: Graph with Hamiltonian Cycle*

    Hamiltonian Cycle: 1 → 2 → 3 → 4 → 1
  ]
]

[
    *Example 3: Graph without Hamiltonian Path*

    No Hamiltonian Path exists!
    (Vertex 1 has degree 3, others have degree 1)
  ]
]

In Example 3, no Hamiltonian path exists because after visiting vertices 2, 3, and 4, we cannot connect them all without revisiting vertex 1.

## Algorithm 1: Backtracking Approach

The most straightforward approach to finding a Hamiltonian path is using backtracking. We start from each vertex and try to build a path by visiting unvisited neighbors. If we get stuck, we backtrack and try a different route.

The algorithm works as follows:
1. Start from a vertex and mark it as visited
2. Try visiting each unvisited neighbor
3. If we've visited all $n$ vertices, we found a Hamiltonian path
4. If we get stuck, backtrack and try a different neighbor
5. If we try all possibilities from all starting vertices and fail, no Hamiltonian path exists

Here's the implementation:


```cpp
#include <bits/stdc++.h>
using namespace std;

int n, m;
vector<vector<int>> adj;
vector<int> path;
vector<bool> visited;
bool found = false;

void backtrack(int u, int depth) {
  if (found) return;  // Already found a solution
  
  if (depth == n) {  // Visited all vertices
    found = true;
    cout << "Hamiltonian path found: ";
    for (int v : path)
      cout << v << " ";
    cout << endl;
    return;
  }
  
  // Try visiting each unvisited neighbor
  for (int v : adj[u]) {
    if (!visited[v]) {
      visited[v] = true;
      path.push_back(v);
      
      backtrack(v, depth + 1);
      
      // Backtrack
      path.pop_back();
      visited[v] = false;
    }
  }
}

int main() {
  cin >> n >> m;
  adj.resize(n + 1);
  visited.resize(n + 1, false);
  
  for (int i = 0; i < m; i++) {
    int u, v;
    cin >> u >> v;
    adj[u].push_back(v);
    adj[v].push_back(u);  // Undirected graph
  }
  
  // Try starting from each vertex
  for (int start = 1; start <= n && !found; start++) {
    path.clear();
    fill(visited.begin(), visited.end(), false);
    
    visited[start] = true;
    path.push_back(start);
    backtrack(start, 1);
  }
  
  if (!found)
    cout << "No Hamiltonian path exists" << endl;
  
  return 0;
}
```


Sample input:


```
5 7
1 2
2 3
3 5
2 5
1 4
2 4
4 5
```


This represents the graph from Example 1 above.

Output:


```
Hamiltonian path found: 1 4 2 5 3
```


The time complexity of this backtracking approach is $O(n!)$ in the worst case, as we might try every possible permutation of vertices. However, with pruning (not visiting already-visited vertices), it performs much better in practice.

## Algorithm 2: Dynamic Programming with Bitmasks

For small values of $n$ (typically $n <= 20$), we can use dynamic programming with bitmasks to efficiently find Hamiltonian paths. This approach is much faster than backtracking when we need to find all Hamiltonian paths or check multiple queries.

The idea is to use a bitmask to represent which vertices we've visited. We define $"dp"["mask"][i]$ as whether it's possible to visit all vertices in the set represented by `mask` and end at vertex $i$.

The recurrence relation is:
$
  "dp"["mask"][i] = cases(
    "true" & "if mask has only bit " i " set" (i.e. "only vertex " i " visited"),
    or.big_("prev vertex " j) "dp"["mask without bit " i][j] & "otherwise, if edge " (j\, i) " exists"
  )
$

Here's the implementation:


```cpp
#include <bits/stdc++.h>
using namespace std;

int n, m;
vector<vector<int>> adj;
bool dp[1 << 20][20];  // dp[mask][i] = can we visit vertices in mask and end at i

bool hasEdge(int u, int v) {
  return find(adj[u].begin(), adj[u].end(), v) != adj[u].end();
}

int main() {
  cin >> n >> m;
  adj.resize(n);
  
  for (int i = 0; i < m; i++) {
    int u, v;
    cin >> u >> v;
    u--; v--;  // 0-indexed for bitmask operations
    adj[u].push_back(v);
    adj[v].push_back(u);
  }
  
  // Initialize: visiting only vertex i
  for (int i = 0; i < n; i++)
    dp[1 << i][i] = true;
  
  // Fill DP table
  for (int mask = 1; mask < (1 << n); mask++) {
    for (int i = 0; i < n; i++) {
      if (!(mask & (1 << i))) continue;  // i not in mask
      if (!dp[mask][i]) continue;  // This state is not reachable
      
      // Try extending the path to vertex j
      for (int j = 0; j < n; j++) {
        if (mask & (1 << j)) continue;  // j already visited
        if (!hasEdge(i, j)) continue;  // No edge from i to j
        
        dp[mask | (1 << j)][j] = true;
      }
    }
  }
  
  // Check if Hamiltonian path exists
  int fullMask = (1 << n) - 1;
  bool found = false;
  
  for (int i = 0; i < n; i++) {
    if (dp[fullMask][i]) {
      found = true;
      break;
    }
  }
  
  if (found)
    cout << "Hamiltonian path exists!" << endl;
  else
    cout << "No Hamiltonian path exists" << endl;
  
  return 0;
}
```


Sample input:


```
5 7
1 2
2 3
3 5
2 5
1 4
2 4
4 5
```


Output:


```
Hamiltonian path exists!
```


The time complexity is $O(2^n \times n^2)$ and space complexity is $O(2^n \times n)$. This is much better than $O(n!)$ for the backtracking approach when $n$ is small.

## Finding Hamiltonian Cycles

A Hamiltonian cycle is just a Hamiltonian path where the last vertex has an edge back to the first vertex. We can modify our DP approach to check for this:


```cpp
#include <bits/stdc++.h>
using namespace std;

int n, m;
vector<vector<int>> adj;
bool dp[1 << 20][20];

bool hasEdge(int u, int v) {
  return find(adj[u].begin(), adj[u].end(), v) != adj[u].end();
}

int main() {
  cin >> n >> m;
  adj.resize(n);
  
  for (int i = 0; i < m; i++) {
    int u, v;
    cin >> u >> v;
    u--; v--;
    adj[u].push_back(v);
    adj[v].push_back(u);
  }
  
  // Initialize
  for (int i = 0; i < n; i++)
    dp[1 << i][i] = true;
  
  // Fill DP table
  for (int mask = 1; mask < (1 << n); mask++) {
    for (int i = 0; i < n; i++) {
      if (!(mask & (1 << i))) continue;
      if (!dp[mask][i]) continue;
      
      for (int j = 0; j < n; j++) {
        if (mask & (1 << j)) continue;
        if (!hasEdge(i, j)) continue;
        
        dp[mask | (1 << j)][j] = true;
      }
    }
  }
  
  // Check for Hamiltonian cycle
  int fullMask = (1 << n) - 1;
  bool found = false;
  
  // Try each vertex as the starting point
  for (int start = 0; start < n; start++) {
    for (int end = 0; end < n; end++) {
      if (start == end) continue;
      
      // Check if we can visit all vertices starting from 'start' and ending at 'end'
      // and there's an edge back to 'start'
      if (dp[fullMask][end] && hasEdge(end, start)) {
        found = true;
        break;
      }
    }
    if (found) break;
  }
  
  if (found)
    cout << "Hamiltonian cycle exists!" << endl;
  else
    cout << "No Hamiltonian cycle exists" << endl;
  
  return 0;
}
```


Sample input for a graph with a Hamiltonian cycle:


```
4 5
1 2
2 3
3 4
4 1
1 3
```


This represents Example 2 from above.

Output:


```
Hamiltonian cycle exists!
```


## Practical Example: Traveling Salesman Problem (TSP)

One of the most famous applications of Hamiltonian paths is the *Traveling Salesman Problem*. Given a weighted graph, find the shortest Hamiltonian cycle (a cycle that visits every vertex exactly once and returns to the start).

Here's a visual representation:

[

  Shortest cycle: A → B → C → D → A (cost = 70)
]
We can solve TSP using DP with bitmasks:


```cpp
#include <bits/stdc++.h>
using namespace std;

int n;
int dist[20][20];  // dist[i][j] = distance from city i to city j
int dp[1 << 20][20];  // dp[mask][i] = min cost to visit cities in mask ending at i
const int INF = 1e9;

int main() {
  cin >> n;
  
  // Read distance matrix
  for (int i = 0; i < n; i++)
    for (int j = 0; j < n; j++)
      cin >> dist[i][j];
  
  // Initialize DP table
  for (int mask = 0; mask < (1 << n); mask++)
    for (int i = 0; i < n; i++)
      dp[mask][i] = INF;
  
  // Start from city 0
  dp[1][0] = 0;
  
  // Fill DP table
  for (int mask = 1; mask < (1 << n); mask++) {
    for (int i = 0; i < n; i++) {
      if (!(mask & (1 << i))) continue;
      if (dp[mask][i] == INF) continue;
      
      // Try extending to city j
      for (int j = 0; j < n; j++) {
        if (mask & (1 << j)) continue;  // Already visited
        
        int newMask = mask | (1 << j);
        dp[newMask][j] = min(dp[newMask][j], dp[mask][i] + dist[i][j]);
      }
    }
  }
  
  // Find minimum cost to visit all cities and return to start
  int fullMask = (1 << n) - 1;
  int ans = INF;
  
  for (int i = 1; i < n; i++)
    ans = min(ans, dp[fullMask][i] + dist[i][0]);
  
  cout << "Minimum cost: " << ans << endl;
  
  return 0;
}
```


Sample input:


```
4
0 10 35 25
10 0 15 30
35 15 0 20
25 30 20 0
```


This represents a complete graph with 4 cities where `dist[i][j]` is the distance from city $i$ to city $j$.

Output:


```
Minimum cost: 70
```


The optimal tour is 0 → 1 → 2 → 3 → 0 with total cost $10 + 15 + 20 + 25 = 70$.

## Optimizations and Tips

1. *Early Pruning:* In the backtracking approach, if the current path length plus the number of unvisited vertices exceeds $n$, we can't form a Hamiltonian path, so prune early.

2. *Vertex Ordering:* Start from vertices with fewer neighbors in backtracking, as they're more likely to fail early and prune more branches.

3. *Degree Conditions:* If any vertex has degree 0, or if in an undirected graph any vertex has degree 1 and it's not a start/end vertex, no Hamiltonian path exists.

4. *Memory Optimization:* For the DP approach, you can use a rolling array technique if you only need to know if a path exists, not reconstruct it.

5. *Directed vs Undirected:* The algorithms above work for undirected graphs. For directed graphs, simply don't add the reverse edge when reading input.

## Summary

Hamiltonian paths and cycles are fundamental concepts in graph theory with applications in routing, scheduling, and optimization problems. While finding them is NP-complete, the dynamic programming approach with bitmasks allows us to solve problems with $n <= 20$ efficiently enough for competitive programming.

Key takeaways:
- Hamiltonian path: visits every vertex exactly once
- Hamiltonian cycle: Hamiltonian path that returns to start
- Backtracking: $O(n!)$ but simple to implement
- DP with bitmasks: $O(2^n \times n^2)$, better for small $n$
- TSP is a weighted version of finding minimum Hamiltonian cycle
