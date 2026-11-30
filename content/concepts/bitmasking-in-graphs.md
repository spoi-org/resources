---
draft: false
title: "Bitmasking in Graphs"
weight: 35
---

Bitmasking is a technique where we use the bits of an integer to represent a set. For example, if we have 5 elements, we can represent any subset using a 5-bit number. The bit at position $i$ is 1 if element $i$ is in the subset, and 0 otherwise.

In graph problems, bitmasking is particularly useful when we need to:
- Track which nodes we've visited
- Enumerate all possible subsets of nodes
- Solve problems on small graphs (typically $n <= 20$)

The most famous application is the *Traveling Salesman Problem (TSP)*.

## Understanding Bitmasks

Before diving into graph algorithms, let's understand basic bitmask operations:


```cpp
// Setting the i-th bit (add element i to the set)
mask |= (1 << i);

// Clearing the i-th bit (remove element i from the set)
mask &= ~(1 << i);

// Toggling the i-th bit
mask ^= (1 << i);

// Checking if the i-th bit is set (is element i in the set?)
bool is_set = mask & (1 << i);

// Iterating through all subsets
for (int mask = 0; mask < (1 << n); mask++) {
    // Process subset represented by mask
}

// Iterating through all set bits in a mask
for (int i = 0; i < n; i++) {
    if (mask & (1 << i)) {
        // Bit i is set
    }
}

// Number of set bits (size of the set)
int count = __builtin_popcount(mask);
```


Let's visualize what a bitmask represents. For $n = 5$ nodes, the bitmask `10110` (binary) = 22 (decimal) represents the set $\{1, 2, 4\}$:

[

]

## Traveling Salesman Problem (TSP)

The TSP asks: Given a complete graph with $n$ cities and distances between each pair, what is the shortest route that visits each city exactly once and returns to the starting city?

Let's consider a small example with 4 cities:

  (0, "A", 0, 2),
  (1, "B", 2, 2),
  (2, "C", 2, 0),
  (3, "D", 0, 0),
)

  (0, 1, 10), (0, 2, 15), (0, 3, 20),
  (1, 2, 35), (1, 3, 25),
  (2, 3, 30),
)

[

]

The DP approach uses the following state:

$
  "dp"["mask"]["i"] = "minimum cost to visit all cities in mask, ending at city" i
$

The recurrence relation is:

$
  "dp"["mask"]["i"] = min_(j in "mask", j != i) ("dp"["mask" without i]["j"] + "dist"[j][i])
$

Here's the complete implementation:


```cpp
#include <bits/stdc++.h>
using namespace std;

const int INF = 1e9;
const int MAXN = 20;

int n;
int dist[MAXN][MAXN]; // Distance matrix
int dp[1 << MAXN][MAXN]; // dp[mask][i] = min cost to visit cities in mask, ending at i

int tsp() {
    // Initialize DP table
    for (int mask = 0; mask < (1 << n); mask++) {
        for (int i = 0; i < n; i++) {
            dp[mask][i] = INF;
        }
    }
    
    // Base case: start at city 0
    dp[1][0] = 0; // mask = 1 means only city 0 is visited
    
    // Iterate through all masks
    for (int mask = 1; mask < (1 << n); mask++) {
        // For each city in the current mask
        for (int i = 0; i < n; i++) {
            if (!(mask & (1 << i))) continue; // City i not in mask
            if (dp[mask][i] == INF) continue; // This state is unreachable
            
            // Try to go to each unvisited city
            for (int j = 0; j < n; j++) {
                if (mask & (1 << j)) continue; // City j already visited
                
                int new_mask = mask | (1 << j); // Add city j to the mask
                dp[new_mask][j] = min(dp[new_mask][j], dp[mask][i] + dist[i][j]);
            }
        }
    }
    
    // Find minimum cost to visit all cities and return to start
    int all_visited = (1 << n) - 1; // All bits set
    int ans = INF;
    
    for (int i = 0; i < n; i++) {
        ans = min(ans, dp[all_visited][i] + dist[i][0]);
    }
    
    return ans;
}

int main() {
    cin >> n;
    
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            cin >> dist[i][j];
        }
    }
    
    cout << "Minimum TSP cost: " << tsp() << endl;
    
    return 0;
}
```


Sample input:


```
4
0 10 15 20
10 0 35 25
15 35 0 30
20 25 30 0
```


Output:


```
Minimum TSP cost: 80
```


The optimal tour is $A arrow B arrow D arrow C arrow A$ with cost $10 + 25 + 30 + 15 = 80$.

The time complexity is $O(2^n \times n^2)$ and space complexity is $O(2^n \times n)$. This works well for $n <= 20$.

## Hamiltonian Path

A closely related problem is finding whether a Hamiltonian path exists (a path that visits each vertex exactly once).

We can modify the TSP approach:


```cpp
#include <bits/stdc++.h>
using namespace std;

int n, m;
vector<int> adj[20];
bool dp[1 << 20][20]; // dp[mask][i] = can we visit cities in mask, ending at i?

bool has_hamiltonian_path() {
    // Base case: each single city is reachable
    for (int i = 0; i < n; i++) {
        dp[1 << i][i] = true;
    }
    
    // Fill DP table
    for (int mask = 1; mask < (1 << n); mask++) {
        for (int i = 0; i < n; i++) {
            if (!(mask & (1 << i))) continue;
            if (!dp[mask][i]) continue;
            
            // Try extending to each neighbor
            for (int j : adj[i]) {
                if (mask & (1 << j)) continue; // Already visited
                
                int new_mask = mask | (1 << j);
                dp[new_mask][j] = true;
            }
        }
    }
    
    // Check if we can visit all nodes
    int all_visited = (1 << n) - 1;
    for (int i = 0; i < n; i++) {
        if (dp[all_visited][i]) {
            return true;
        }
    }
    
    return false;
}

int main() {
    cin >> n >> m;
    
    for (int i = 0; i < m; i++) {
        int u, v;
        cin >> u >> v;
        adj[u].push_back(v);
        // For undirected graph, add: adj[v].push_back(u);
    }
    
    if (has_hamiltonian_path()) {
        cout << "Hamiltonian path exists!" << endl;
    } else {
        cout << "No Hamiltonian path." << endl;
    }
    
    return 0;
}
```


Sample input (directed graph):


```
4 5
0 1
1 2
2 3
0 2
1 3
```


Output:


```
Hamiltonian path exists!
```


One possible path is $0 arrow 1 arrow 2 arrow 3$.

## Subset Sum DP on Graphs

Another application of bitmasking is when we want to select a subset of vertices that satisfies certain properties. For example, finding the maximum independent set (a set of vertices with no edges between them).

Here's an example for a small graph:

  (0, "1", 1, 2),
  (1, "2", 3, 2),
  (2, "3", 2, 1),
  (3, "4", 0, 0),
  (4, "5", 2, 0),
  (5, "6", 4, 0),
)

  (0, 1), (0, 2), (1, 2), (2, 3), (2, 4), (2, 5), (4, 5)
)

[

]


```cpp
#include <bits/stdc++.h>
using namespace std;

int n, m;
bool adj[20][20]; // Adjacency matrix
int max_independent_set = 0;

bool is_independent_set(int mask) {
    // Check if any two vertices in the mask are connected
    for (int i = 0; i < n; i++) {
        if (!(mask & (1 << i))) continue;
        
        for (int j = i + 1; j < n; j++) {
            if (!(mask & (1 << j))) continue;
            
            if (adj[i][j]) {
                return false; // There's an edge between i and j
            }
        }
    }
    return true;
}

int main() {
    cin >> n >> m;
    
    for (int i = 0; i < m; i++) {
        int u, v;
        cin >> u >> v;
        adj[u][v] = adj[v][u] = true;
    }
    
    // Try all possible subsets
    for (int mask = 0; mask < (1 << n); mask++) {
        if (is_independent_set(mask)) {
            int size = __builtin_popcount(mask);
            max_independent_set = max(max_independent_set, size);
        }
    }
    
    cout << "Maximum independent set size: " << max_independent_set << endl;
    
    return 0;
}
```


Sample input:


```
6 7
0 1
0 2
1 2
2 3
2 4
2 5
4 5
```


Output:


```
Maximum independent set size: 3
```


One maximum independent set is $\{1, 3, 5\}$ with size 3.

## Bitmask DP for Graph Coloring

Another classic problem is determining if a graph can be colored with $k$ colors such that no two adjacent vertices have the same color.

For small graphs, we can use bitmask DP where each state represents which color is assigned to each vertex:


```cpp
#include <bits/stdc++.h>
using namespace std;

int n, m, k; // n vertices, m edges, k colors
vector<int> adj[20];
int color[20]; // color[i] = color of vertex i
bool found = false;

void try_coloring(int u) {
    if (found) return;
    
    if (u == n) {
        found = true;
        return;
    }
    
    // Try each color for vertex u
    for (int c = 0; c < k; c++) {
        bool valid = true;
        
        // Check if this color conflicts with any neighbor
        for (int v : adj[u]) {
            if (v < u && color[v] == c) {
                valid = false;
                break;
            }
        }
        
        if (valid) {
            color[u] = c;
            try_coloring(u + 1);
            if (found) return;
        }
    }
}

int main() {
    cin >> n >> m >> k;
    
    for (int i = 0; i < m; i++) {
        int u, v;
        cin >> u >> v;
        adj[u].push_back(v);
        adj[v].push_back(u);
    }
    
    try_coloring(0);
    
    if (found) {
        cout << "Graph can be colored with " << k << " colors!" << endl;
        cout << "Coloring: ";
        for (int i = 0; i < n; i++) {
            cout << color[i] << " ";
        }
        cout << endl;
    } else {
        cout << "Cannot color with " << k << " colors." << endl;
    }
    
    return 0;
}
```


Sample input:


```
4 4 3
0 1
1 2
2 3
3 0
```


Output:


```
Graph can be colored with 3 colors!
Coloring: 0 1 0 1
```


This represents a valid 3-coloring where vertices 0 and 2 have color 0, and vertices 1 and 3 have color 1.

## Summary of Bitmask Techniques

When solving graph problems with bitmasks, remember:

1. *Size Limit*: Bitmasks work for small $n$ (typically $n <= 20$). Beyond this, $2^n$ becomes too large.

2. *State Representation*: Think carefully about what your bitmask represents - visited nodes, selected nodes, assigned properties, etc.

3. *Transitions*: When filling your DP table, ensure you're iterating through masks in the correct order (usually increasing order).

4. *Space Optimization*: Sometimes you can reduce space by only storing the previous layer of DP states.

5. *Combining Techniques*: Bitmask DP often combines well with other techniques like tree DP or graph algorithms.

For more advanced bitmask techniques and optimizations, you can explore subset enumeration tricks like iterating through submasks or using bitmask convolution. These are powerful tools for competitive programming.
