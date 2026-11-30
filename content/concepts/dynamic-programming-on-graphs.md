---
draft: false
title: "Dynamic Programming on Graphs"
weight: 34
---

Dynamic programming (DP) is a technique where you break down a problem into smaller subproblems, solve each subproblem once, and store the results to avoid redundant calculations. When combined with graphs, DP becomes a powerful tool for solving path-related problems, tree problems, and optimization problems on graphs.

The key insight is that many graph problems have *optimal substructure* - the optimal solution to a problem contains optimal solutions to its subproblems. For example, the shortest path from A to C through B contains the shortest path from A to B.

## Shortest Path with DP

Let's start with a classic problem: finding the shortest path in a Directed Acyclic Graph (DAG). Unlike Dijkstra's algorithm which works on any graph with non-negative weights, we can use a simpler DP approach for DAGs.

Consider the following directed acyclic graph:

  (0, "A", 1, 2),
  (1, "B", 3, 2),
  (2, "C", 1, 0),
  (3, "D", 3, 0),
  (4, "E", 5, 1),
)

  (0, 1, 2),   // A -> B (weight 2)
  (0, 2, 4),   // A -> C (weight 4)
  (1, 3, 3),   // B -> D (weight 3)
  (2, 1, 1),   // C -> B (weight 1)
  (2, 3, 5),   // C -> D (weight 5)
  (1, 4, 2),   // B -> E (weight 2)
  (3, 4, 1),   // D -> E (weight 1)
)

[

]

To find the shortest path from node A to all other nodes, we can use DP with the following recurrence:

$
  "dp"[v] = cases(
    0 quad &"if" v = "start",
    min_(u arrow v) ("dp"[u] + "weight"(u arrow v)) quad &"otherwise"
  )
$

The key is to process nodes in *topological order*. This ensures that when we compute `dp[v]`, all nodes that can reach `v` have already been processed.

Here's the implementation:


```cpp
#include <bits/stdc++.h>
using namespace std;

const int INF = 1e9;

int n, m;
vector<pair<int, int>> adj[100005]; // adj[u] = {v, weight}
int dp[100005];
bool visited[100005];
vector<int> topo_order;

void dfs(int u) {
    visited[u] = true;
    for (auto [v, w] : adj[u]) {
        if (!visited[v])
            dfs(v);
    }
    topo_order.push_back(u); // Add to topological order after visiting all children
}

int main() {
    cin >> n >> m;
    
    for (int i = 0; i < m; i++) {
        int u, v, w;
        cin >> u >> v >> w;
        adj[u].push_back({v, w});
    }
    
    // Compute topological order
    for (int i = 0; i < n; i++) {
        if (!visited[i])
            dfs(i);
    }
    
    reverse(topo_order.begin(), topo_order.end());
    
    // Initialize DP
    fill(dp, dp + n, INF);
    dp[0] = 0; // Assuming 0 is the source
    
    // Process in topological order
    for (int u : topo_order) {
        if (dp[u] == INF) continue; // Unreachable node
        
        for (auto [v, w] : adj[u]) {
            dp[v] = min(dp[v], dp[u] + w);
        }
    }
    
    // Output shortest distances
    for (int i = 0; i < n; i++) {
        if (dp[i] == INF)
            cout << "INF" << " ";
        else
            cout << dp[i] << " ";
    }
    cout << endl;
    
    return 0;
}
```


Sample input:


```
5 7
0 1 2
0 2 4
1 3 3
2 1 1
2 3 5
1 4 2
3 4 1
```


Output:


```
0 2 4 5 6
```


The algorithm works in $O(V + E)$ time where $V$ is the number of vertices and $E$ is the number of edges. This is faster than Dijkstra's $O((V + E) log V)$ for DAGs.

## Counting Paths with DP

Another common use of DP on graphs is counting the number of paths between two nodes. Let's say we want to count all paths from node A to node E in our previous graph.

The recurrence relation is:

$
  "paths"[v] = cases(
    1 quad &"if" v = "start",
    sum_(u arrow v) "paths"[u] quad &"otherwise"
  )
$

Here's the code:


```cpp
#include <bits/stdc++.h>
using namespace std;

const int MOD = 1e9 + 7; // Use modulo to prevent overflow

int n, m;
vector<int> adj[100005];
long long paths[100005];
bool visited[100005];
vector<int> topo_order;

void dfs(int u) {
    visited[u] = true;
    for (int v : adj[u]) {
        if (!visited[v])
            dfs(v);
    }
    topo_order.push_back(u);
}

int main() {
    cin >> n >> m;
    
    for (int i = 0; i < m; i++) {
        int u, v;
        cin >> u >> v;
        adj[u].push_back(v);
    }
    
    // Compute topological order
    for (int i = 0; i < n; i++) {
        if (!visited[i])
            dfs(i);
    }
    
    reverse(topo_order.begin(), topo_order.end());
    
    // Initialize: 1 path to the source (itself)
    paths[0] = 1;
    
    // Process in topological order
    for (int u : topo_order) {
        for (int v : adj[u]) {
            paths[v] = (paths[v] + paths[u]) % MOD;
        }
    }
    
    // Output number of paths to each node
    for (int i = 0; i < n; i++) {
        cout << paths[i] << " ";
    }
    cout << endl;
    
    return 0;
}
```


Sample input:


```
5 7
0 1
0 2
1 3
2 1
2 3
1 4
3 4
```


Output:


```
1 2 1 3 5
```


This means there are 5 different paths from node 0 to node 4.

## Tree DP

Trees are special graphs (connected acyclic graphs), and DP on trees is particularly useful. A common pattern is to compute something for each subtree and combine the results.

Let's solve a classic problem: find the diameter of a tree (the longest path between any two nodes).

Here's a tree example:

  (0, "1", 2, 3),
  (1, "2", 1, 2),
  (2, "3", 3, 2),
  (3, "4", 0, 1),
  (4, "5", 2, 1),
  (5, "6", 4, 1),
  (6, "7", 1, 0),
)

  (0, 1), (0, 2), (1, 3), (1, 4), (2, 5), (3, 6)
)

[

]

For each node, we'll compute:
- `dp[u]` = the maximum depth of the subtree rooted at `u`
- During the computation, we'll track the maximum sum of two depths from the same node (the diameter)

The recurrence is:

$
  "dp"[u] = 1 + max_(v in "children"(u)) "dp"[v]
$

And the diameter passing through node $u$ is the sum of the two largest depths among its children.

Here's the implementation:


```cpp
#include <bits/stdc++.h>
using namespace std;

int n;
vector<int> adj[100005];
int dp[100005]; // Maximum depth of subtree
int diameter = 0;

void dfs(int u, int parent) {
    vector<int> child_depths;
    
    for (int v : adj[u]) {
        if (v == parent) continue;
        
        dfs(v, u);
        child_depths.push_back(dp[v]);
    }
    
    // dp[u] is 1 + max depth of children
    dp[u] = 1;
    if (!child_depths.empty()) {
        dp[u] += *max_element(child_depths.begin(), child_depths.end());
    }
    
    // Update diameter: sum of two largest child depths
    sort(child_depths.rbegin(), child_depths.rend()); // Sort descending
    
    if (child_depths.size() >= 2) {
        diameter = max(diameter, child_depths[0] + child_depths[1]);
    }
    if (child_depths.size() >= 1) {
        diameter = max(diameter, child_depths[0]);
    }
}

int main() {
    cin >> n;
    
    for (int i = 0; i < n - 1; i++) {
        int u, v;
        cin >> u >> v;
        adj[u].push_back(v);
        adj[v].push_back(u);
    }
    
    dfs(0, -1); // Start DFS from node 0
    
    cout << "Tree diameter: " << diameter << endl;
    
    return 0;
}
```


Sample input:


```
7
0 1
0 2
1 3
1 4
2 5
3 6
```


Output:


```
Tree diameter: 4
```


The diameter is 4, corresponding to the path from node 6 to node 5 (or 6 to 4): $6 arrow 3 arrow 1 arrow 0 arrow 2 arrow 5$.
