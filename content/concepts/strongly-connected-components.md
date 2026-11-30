---
draft: false
title: "Strongly Connected Components"
weight: 31
---

A *strongly connected component (SCC)* is a maximal subset of vertices in a directed graph where every vertex is reachable from every other vertex in that subset. In other words, for any two vertices $u$ and $v$ in an SCC, there exists a path from $u$ to $v$ and a path from $v$ to $u$.

Understanding SCCs is crucial for many graph problems. For example, if you're modeling a network of websites with hyperlinks, an SCC would represent a group of pages where you can navigate from any page to any other page by following links.

Let's visualize what an SCC looks like:

[

]

In this graph, there are two SCCs: $\{1, 2, 3\}$ and $\{4, 5, 6\}$. Within SCC 1, you can reach any vertex from any other vertex (for example, $1 \rightarrow 2 \rightarrow 3 \rightarrow 1$). The same is true for SCC 2. However, while you can go from SCC 1 to SCC 2, you cannot return from SCC 2 to SCC 1, so they form separate components.

## Why Are SCCs Useful?

SCCs have many practical applications:

1. *Condensation graphs*: You can compress each SCC into a single vertex, creating a directed acyclic graph (DAG). This simplifies many graph problems.

2. *Cycle detection*: If an SCC has more than one vertex, it contains a cycle.

3. *Reachability*: All vertices in an SCC can reach each other, making it easier to answer reachability queries.

## Finding SCCs: Kosaraju's Algorithm

There are two main algorithms for finding SCCs: *Kosaraju's algorithm* and *Tarjan's algorithm*. We'll focus on Kosaraju's algorithm because it's easier to understand and implement.

Kosaraju's algorithm works in three steps:

1. *First DFS*: Perform a DFS on the original graph and record the finish times of each vertex (the order in which DFS completes processing each vertex).

2. *Transpose the graph*: Reverse all edges in the graph.

3. *Second DFS*: Perform DFS on the transposed graph, but process vertices in decreasing order of their finish times from step 1. Each DFS tree in this step is one SCC.

Let's see why this works. Consider the following graph:

[

]

After the first DFS starting from vertex A, the finish times might be: $D = 1, A = 2, E = 3, C = 4, B = 5$.

Now we transpose the graph (reverse all edges):

[

]

In the second DFS on the transposed graph, we process vertices in decreasing order of finish times: $B, C, E, A, D$.

- Starting from B: We visit $B \rightarrow A \rightarrow D$, finding SCC $\{A, B, D\}$
- Starting from C: We visit $C$, but it leads to already-visited vertices, so SCC $\{C\}$
- Starting from E: We visit $E$, finding SCC $\{E\}$

So the three SCCs are: $\{A, B, D\}, \{C\}, \{E\}$.

Here's the implementation of Kosaraju's algorithm:


```cpp
#include <bits/stdc++.h>
using namespace std;

int n, m;
vector<vector<int>> adj, radj; // adj is the graph, radj is the transposed graph
vector<bool> vis;
vector<int> order; // stores vertices in order of finish time
vector<int> comp; // comp[i] tells us which SCC vertex i belongs to

void dfs1(int u) {
  vis[u] = true;
  for (int v : adj[u]) {
    if (!vis[v])
      dfs1(v);
  }
  order.push_back(u); // add to order when finishing this vertex
}

void dfs2(int u, int c) {
  comp[u] = c; // assign this vertex to component c
  for (int v : radj[u]) {
    if (comp[v] == -1)
      dfs2(v, c);
  }
}

void kosaraju() {
  // Step 1: First DFS to get finish times
  vis.assign(n, false);
  for (int i = 0; i < n; i++) {
    if (!vis[i])
      dfs1(i);
  }

  // Step 2: Transpose graph (already done while reading input)

  // Step 3: Second DFS in reverse order of finish times
  comp.assign(n, -1);
  int scc_count = 0;
  reverse(order.begin(), order.end()); // process in decreasing finish time
  
  for (int u : order) {
    if (comp[u] == -1) {
      dfs2(u, scc_count);
      scc_count++;
    }
  }

  cout << "Number of SCCs: " << scc_count << endl;
  
  // Print which vertices belong to which SCC
  for (int i = 0; i < scc_count; i++) {
    cout << "SCC " << i + 1 << ": ";
    for (int j = 0; j < n; j++) {
      if (comp[j] == i)
        cout << j << " ";
    }
    cout << endl;
  }
}

int main() {
  cin >> n >> m;
  adj.resize(n);
  radj.resize(n);

  for (int i = 0; i < m; i++) {
    int u, v;
    cin >> u >> v;
    adj[u].push_back(v);
    radj[v].push_back(u); // reversed edge for transpose
  }

  kosaraju();

  return 0;
}
```


Sample input (for the graph shown earlier with A=0, B=1, C=2, D=3, E=4):


```
  5 6
  0 1
  1 2
  1 3
  3 0
  3 4
  2 4
  ```


]

Output:


```
  Number of SCCs: 3
  SCC 1: 4 
  SCC 2: 2 
  SCC 3: 0 1 3
  ```


]

## Time Complexity

Kosaraju's algorithm runs in $O(n + m)$ time where $n$ is the number of vertices and $m$ is the number of edges:

- First DFS: $O(n + m)$
- Transposing the graph: $O(m)$ (done during input)
- Second DFS: $O(n + m)$

The space complexity is also $O(n + m)$ for storing both the original and transposed graphs.

## Practical Application: 2-SAT Problem

One important application of SCCs is solving the *2-SAT problem*. In 2-SAT, you have boolean variables and clauses with exactly two literals each. The goal is to determine if there's an assignment that satisfies all clauses.

For example: $(x_1 or x_2) and (not x_1 or x_3) and (not x_2 or not x_3)$

We can model this as a graph where for each clause $(a or b)$, we add edges $not a \rightarrow b$ and $not b \rightarrow a$ (meaning "if not a is true, then b must be true").

The 2-SAT problem is satisfiable if and only if for every variable $x_i$, the vertices $x_i$ and $not x_i$ are in different SCCs. If they're in the same SCC, it means $x_i \rightarrow not x_i$ and $not x_i \rightarrow x_i$, which is a contradiction.

Here's an example of solving 2-SAT:


```cpp
#include <bits/stdc++.h>
using namespace std;

int n, m;
vector<vector<int>> adj, radj;
vector<bool> vis;
vector<int> order, comp;

void dfs1(int u) {
  vis[u] = true;
  for (int v : adj[u])
    if (!vis[v]) dfs1(v);
  order.push_back(u);
}

void dfs2(int u, int c) {
  comp[u] = c;
  for (int v : radj[u])
    if (comp[v] == -1) dfs2(v, c);
}

bool solve2SAT() {
  vis.assign(2 * n, false);
  order.clear();
  
  for (int i = 0; i < 2 * n; i++)
    if (!vis[i]) dfs1(i);

  comp.assign(2 * n, -1);
  reverse(order.begin(), order.end());
  
  int scc_count = 0;
  for (int u : order) {
    if (comp[u] == -1) {
      dfs2(u, scc_count);
      scc_count++;
    }
  }

  // Check if any variable and its negation are in the same SCC
  for (int i = 0; i < n; i++) {
    if (comp[2 * i] == comp[2 * i + 1])
      return false; // unsatisfiable
  }
  return true; // satisfiable
}

int main() {
  cin >> n >> m; // n variables, m clauses
  adj.resize(2 * n); // 2*i is x_i, 2*i+1 is NOT x_i
  radj.resize(2 * n);

  for (int i = 0; i < m; i++) {
    int a, b;
    cin >> a >> b;
    // a and b are signed: positive means the variable, negative means its negation
    // Convert to vertex indices
    int va = (a > 0) ? 2 * (a - 1) : 2 * (-a - 1) + 1;
    int vb = (b > 0) ? 2 * (b - 1) : 2 * (-b - 1) + 1;
    int nota = (a > 0) ? 2 * (a - 1) + 1 : 2 * (-a - 1);
    int notb = (b > 0) ? 2 * (b - 1) + 1 : 2 * (-b - 1);

    // (a OR b) means (NOT a => b) and (NOT b => a)
    adj[nota].push_back(vb);
    radj[vb].push_back(nota);
    adj[notb].push_back(va);
    radj[va].push_back(notb);
  }

  if (solve2SAT())
    cout << "Satisfiable" << endl;
  else
    cout << "Not satisfiable" << endl;

  return 0;
}
```


Sample input (3 variables, 3 clauses: $(x_1 or x_2) and (not x_1 or x_3) and (not x_2 or not x_3)$):


```
  3 3
  1 2
  -1 3
  -2 -3
  ```


]

Output:


```
  Satisfiable
  ```


]

## Condensation Graph

Once you've found all SCCs, you can create a *condensation graph* where each SCC becomes a single vertex. This graph is always a DAG (directed acyclic graph), which makes many problems easier to solve.

[

]

For the `std::queue` documentation used in graph traversals, click [here](https://en.cppreference.com/w/cpp/container/queue).
For more on graph algorithms, see the DFS documentation at [CP-Algorithms](https://cp-algorithms.com/graph/depth-first-search.html).
