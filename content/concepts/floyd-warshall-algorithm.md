---
draft: false
title: "Floyd-Warshall Algorithm"
weight: 24
---

Let's say you have a weighted graph with $n$ vertices. You want to find the shortest path between *every pair of vertices*. One way to solve this would be to run Dijkstra's algorithm from each vertex, which would take $O(n^2 log n)$ time. However, there's a simpler algorithm that can solve this problem in $O(n^3)$ time called the *Floyd-Warshall algorithm*.

The Floyd-Warshall algorithm works on graphs with negative edge weights, as long as there are no negative cycles. It's based on a simple idea: for every pair of vertices $(i, j)$, we try using each vertex $k$ as an intermediate point and see if going through $k$ gives us a shorter path than the direct path from $i$ to $j$.

## The Algorithm

The algorithm maintains a 2D array `dist[i][j]` which stores the shortest distance from vertex $i$ to vertex $j$. Initially, `dist[i][j]` is set to the weight of the edge from $i$ to $j$ if such an edge exists, or infinity ($infinity$) if no edge exists. For each vertex, the distance to itself is 0, so `dist[i][i] = 0`.

The core idea is to iteratively improve our estimates of the shortest paths. For each intermediate vertex $k$, we check if going from $i$ to $j$ through $k$ is shorter than the current best path from $i$ to $j$. Mathematically:

$
  "dist"[i][j] = min("dist"[i][j], "dist"[i][k] + "dist"[k][j])
$

We do this for all pairs $(i, j)$ and all possible intermediate vertices $k$. The key insight is that after considering all vertices from 1 to $k$ as intermediate points, `dist[i][j]` contains the shortest path from $i$ to $j$ that only uses vertices 1 through $k$ as intermediate points.

Here's a visual example. Consider this graph:

[

]

The adjacency matrix and initial distance matrix would look like:

[

- 1
- 2
- 3
- 4
- 1
- 0
- 4
- 2
- 1
- 2
- $infinity$
- 0
- 1
- 3
- 3
- $infinity$
- $infinity$
- 0
- 5
- 4
- $infinity$
- $infinity$
- $infinity$
- 0

]

After running Floyd-Warshall, the shortest distances between all pairs would be:

[

- 1
- 2
- 3
- 4
- 1
- 0
- 3
- 2
- 1
- 2
- $infinity$
- 0
- 1
- 3
- 3
- $infinity$
- $infinity$
- 0
- 5
- 4
- $infinity$
- $infinity$
- $infinity$
- 0

]

Notice that `dist[1][2]` changed from 4 to 3, because the path $1 \rightarrow 3 \rightarrow 2$ (length $2 + 1 = 3$) is shorter than the direct edge $1 \rightarrow 2$ (length 4).

## Implementation

Here's the implementation of the Floyd-Warshall algorithm:


```cpp
#include <bits/stdc++.h>
using namespace std;

const int INF = 1e9; // Use a large value to represent infinity

int main(){
  int n, m;
  cin >> n >> m; // n = number of vertices, m = number of edges
  
  // Initialize distance matrix with infinity
  vector<vector<int>> dist(n + 1, vector<int>(n + 1, INF));
  
  // Distance from a vertex to itself is 0
  for(int i = 1; i <= n; i++)
    dist[i][i] = 0;
  
  // Read the edges
  for(int i = 0; i < m; i++){
    int u, v, w;
    cin >> u >> v >> w; // edge from u to v with weight w
    dist[u][v] = min(dist[u][v], w); // in case of multiple edges, keep the minimum
  }
  
  // Floyd-Warshall algorithm
  for(int k = 1; k <= n; k++){ // intermediate vertex
    for(int i = 1; i <= n; i++){ // source vertex
      for(int j = 1; j <= n; j++){ // destination vertex
        if(dist[i][k] != INF && dist[k][j] != INF)
          dist[i][j] = min(dist[i][j], dist[i][k] + dist[k][j]);
      }
    }
  }
  
  // Print the shortest distances
  cout << "Shortest distances between all pairs:" << endl;
  for(int i = 1; i <= n; i++){
    for(int j = 1; j <= n; j++){
      if(dist[i][j] == INF)
        cout << "INF ";
      else
        cout << dist[i][j] << " ";
    }
    cout << endl;
  }
  
  return 0;
}
```


Sample input:


```
  4 6
  1 2 4
  1 3 2
  3 2 1
  1 4 1
  2 4 3
  3 4 5
  ```


]

Output:


```
  Shortest distances between all pairs:
  0 3 2 1 
  INF 0 INF 3 
  INF 1 0 4 
  INF INF INF 0
  ```


]

## Detecting Negative Cycles

One useful property of Floyd-Warshall is that it can detect negative cycles. A *negative cycle* is a cycle in the graph where the sum of edge weights is negative. If such a cycle exists, there is no shortest path because you can keep going around the cycle to make the path arbitrarily short.

After running Floyd-Warshall, if `dist[i][i] < 0` for any vertex $i$, then there exists a negative cycle in the graph. This is because the distance from a vertex to itself should always be 0 unless you can reach it again through a path with negative total weight.

Here's how to check for negative cycles:


```cpp
// After running Floyd-Warshall
bool hasNegativeCycle = false;
for(int i = 1; i <= n; i++){
  if(dist[i][i] < 0){
    hasNegativeCycle = true;
    break;
  }
}

if(hasNegativeCycle)
  cout << "Graph contains a negative cycle!" << endl;
```


## Path Reconstruction

If you want to not only find the shortest distance but also reconstruct the actual path, you can maintain a `next` matrix. `next[i][j]` stores the next vertex to visit on the shortest path from $i$ to $j$.

Here's the modified implementation:


```cpp
#include <bits/stdc++.h>
using namespace std;

const int INF = 1e9;

int main(){
  int n, m;
  cin >> n >> m;
  
  vector<vector<int>> dist(n + 1, vector<int>(n + 1, INF));
  vector<vector<int>> next(n + 1, vector<int>(n + 1, -1));
  
  for(int i = 1; i <= n; i++)
    dist[i][i] = 0;
  
  for(int i = 0; i < m; i++){
    int u, v, w;
    cin >> u >> v >> w;
    if(w < dist[u][v]){
      dist[u][v] = w;
      next[u][v] = v; // next vertex after u on the path to v is v itself
    }
  }
  
  // Floyd-Warshall with path reconstruction
  for(int k = 1; k <= n; k++){
    for(int i = 1; i <= n; i++){
      for(int j = 1; j <= n; j++){
        if(dist[i][k] != INF && dist[k][j] != INF){
          if(dist[i][k] + dist[k][j] < dist[i][j]){
            dist[i][j] = dist[i][k] + dist[k][j];
            next[i][j] = next[i][k]; // to go from i to j, first go to where we go from i to k
          }
        }
      }
    }
  }
  
  // Function to reconstruct path from u to v
  auto getPath = [&](int u, int v) -> vector<int> {
    if(next[u][v] == -1)
      return {}; // no path exists
    
    vector<int> path = {u};
    while(u != v){
      u = next[u][v];
      path.push_back(u);
    }
    return path;
  };
  
  // Example: print path from vertex 1 to vertex 2
  vector<int> path = getPath(1, 2);
  if(path.empty())
    cout << "No path from 1 to 2" << endl;
  else{
    cout << "Path from 1 to 2: ";
    for(int i = 0; i < path.size(); i++){
      cout << path[i];
      if(i != path.size() - 1)
        cout << " -> ";
    }
    cout << " (distance: " << dist[1][2] << ")" << endl;
  }
  
  return 0;
}
```


Sample input:


```
  4 6
  1 2 4
  1 3 2
  3 2 1
  1 4 1
  2 4 3
  3 4 5
  ```


]

Output:


```
  Path from 1 to 2: 1 -> 3 -> 2 (distance: 3)
  ```


]

## Time and Space Complexity

The Floyd-Warshall algorithm has a time complexity of $O(n^3)$ because of the three nested loops over all vertices. The space complexity is $O(n^2)$ for storing the distance matrix.

While $O(n^3)$ might seem slow, for small graphs (say $n <= 400$), Floyd-Warshall is often the simplest and most practical choice for finding all-pairs shortest paths. For larger graphs or when you only need shortest paths from a single source, other algorithms like Dijkstra's or Bellman-Ford might be more appropriate.

## When to Use Floyd-Warshall

Use Floyd-Warshall when:
- You need shortest paths between *all pairs* of vertices
- The graph is small ($n <= 400$ typically)
- The graph mpay have negative edge weights (but no negative cycles)
- You want a simple, easy-to-implement solution

Don't use Floyd-Warshall when:
- You only need shortest paths from a single source (use Dijkstra's or Bellman-Ford instead)
- The graph is very large ($n > 1000$) as $O(n^3)$ will be too slow
- You're working with an unweighted graph (use BFS instead)
