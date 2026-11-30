---
draft: false
title: "Tree Algorithms Concepts"
weight: 41
---

Trees are one of the most important data structures in competitive programming. Unlike general graphs, trees have special properties that enable efficient algorithms. This section covers the fundamental concepts you'll need to solve tree problems.

## What is a Tree?

A *tree* is a connected graph with no cycles. If a tree has $n$ nodes, it always has exactly $n - 1$ edges. This is a fundamental property: adding any edge creates a cycle, and removing any edge disconnects the tree.

[

]

The key properties of trees are:
- *Exactly one path* between any two nodes
- *$n$ nodes means $n-1$ edges* (always)
- *No cycles* - removing this constraint gives a general graph
- *Connected* - all nodes are reachable from any other node

## Rooted Trees and Terminology

When we designate one node as the *root*, the tree becomes a *rooted tree* with a hierarchical structure. This gives meaning to concepts like "parent", "child", and "subtree".

[

]

*Key terminology:*
- *Root*: The top node (often node 1 in problems)
- *Parent*: The node directly above. Node 2's parent is 1.
- *Children*: Nodes directly below. Node 2's children are 4 and 5.
- *Leaf*: A node with no children (nodes 5, 6, 7, 8 above)
- *Subtree*: A node and all its descendants
- *Depth*: Distance from root. Root has depth 0.
- *Height*: Maximum depth in the tree
- *Ancestor*: Any node on the path to root
- *Descendant*: Any node in a node's subtree

## Tree Representation in Code

The most common way to represent a tree is with an *adjacency list*. For each node, we store a list of its neighbors.


```cpp
int n;  // number of nodes
vector<vector<int>> adj(n + 1);  // adj[u] = list of neighbors of u

// Reading n-1 edges
for (int i = 0; i < n - 1; i++) {
    int a, b;
    cin >> a >> b;
    adj[a].push_back(b);
    adj[b].push_back(a);  // undirected edge
}
```


For rooted trees, we often also store the parent of each node:


```cpp
vector<int> parent(n + 1);

void root_tree(int u, int par) {
    parent[u] = par;
    for (int v : adj[u]) {
        if (v != par) {
            root_tree(v, u);
        }
    }
}

// Call with: root_tree(1, 0);  // root at node 1, no parent (0)
```


## Subtree Size and Basic Tree DP

One of the most fundamental tree computations is finding the size of each subtree. This is done with a simple DFS:


```cpp
vector<int> subtree_size(n + 1);

int compute_size(int u, int parent) {
    subtree_size[u] = 1;  // count self
    for (int v : adj[u]) {
        if (v != parent) {
            subtree_size[u] += compute_size(v, u);
        }
    }
    return subtree_size[u];
}
```


[

]

This pattern of computing values bottom-up (from leaves to root) is the foundation of *Tree DP*.

## Tree Diameter

The *diameter* of a tree is the longest path between any two nodes. There are two classic approaches:

*Approach 1: Two BFS/DFS*
1. Start from any node, find the farthest node $u$
2. From $u$, find the farthest node $v$
3. The distance from $u$ to $v$ is the diameter

This works because the farthest node from any node must be an endpoint of some diameter.

*Approach 2: Tree DP (Single DFS)*
For each node, track the two longest paths going down. The diameter passing through that node is their sum.


```cpp
int diameter = 0;

int dfs(int u, int parent) {
    int max1 = 0, max2 = 0;  // two longest paths down

    for (int v : adj[u]) {
        if (v == parent) continue;
        int d = dfs(v, u) + 1;

        if (d > max1) { max2 = max1; max1 = d; }
        else if (d > max2) { max2 = d; }
    }

    diameter = max(diameter, max1 + max2);
    return max1;
}
```


[

]

## Euler Tour (Tree Flattening)

The *Euler Tour* technique converts a tree into an array by recording when we enter and exit each node during DFS. This is incredibly powerful because it transforms *subtree queries* into *range queries*.


```cpp
int timer = 0;
vector<int> tin(n + 1), tout(n + 1);

void euler_tour(int u, int parent) {
    tin[u] = ++timer;  // entry time

    for (int v : adj[u]) {
        if (v != parent) {
            euler_tour(v, u);
        }
    }

    tout[u] = timer;  // exit time
}
```


[

]

*Key property*: The subtree of node $u$ corresponds to the range $["tin"[u], "tout"[u]]$ in the flattened array.

This means:
- *Subtree sum query* → Range sum query on the array
- *Update node value* → Point update on the array
- We can use Segment Trees or Fenwick Trees!

## Lowest Common Ancestor (LCA)

The *Lowest Common Ancestor* of two nodes $a$ and $b$ is the deepest node that is an ancestor of both. LCA is fundamental for many tree problems.

Using binary lifting, we can find LCA in O(log n):

1. Bring both nodes to the same depth (lift the deeper one)
2. If they're the same, we found the LCA
3. Otherwise, binary search: lift both until just below LCA


```cpp
vector<int> depth(n + 1);

int lca(int a, int b) {
    // Step 1: Make a the shallower node
    if (depth[a] > depth[b]) swap(a, b);

    // Step 2: Lift b to same depth as a
    int diff = depth[b] - depth[a];
    for (int j = 0; j < MAXLOG; j++) {
        if (diff & (1 << j)) {
            b = up[b][j];
        }
    }

    // Step 3: If same, found LCA
    if (a == b) return a;

    // Step 4: Binary search for LCA
    for (int j = MAXLOG - 1; j >= 0; j--) {
        if (up[a][j] != up[b][j]) {
            a = up[a][j];
            b = up[b][j];
        }
    }
    return up[a][0];  // parent of where they met
}
```


[

]

*Key application - Distance formula*:
$
"dist"(a, b) = "depth"[a] + "depth"[b] - 2 \cdot "depth"["LCA"(a, b)]
$

## Rerooting Technique

The *rerooting technique* (also called *tree DP with rerooting*) is used when we need to compute a value for each node *as if it were the root*. The naive approach would run a full DFS from each node (O(n²)), but rerooting does it in O(n) with two passes.

*Idea*: First compute values with node 1 as root. Then propagate: when moving from parent to child, update values using what we know.

[

]

*Common applications*:
- Tree Distances I: Maximum distance from each node
- Tree Distances II: Sum of distances from each node
- Many "compute X for each node as root" problems

## Heavy-Light Decomposition (HLD)

*Heavy-Light Decomposition* breaks a tree into chains so that any path crosses at most O(log n) chains. Combined with a segment tree, this allows O(log² n) path queries with updates.

*Definitions*:
- *Heavy child*: The child with the largest subtree
- *Heavy edge*: Edge to the heavy child
- *Light edge*: All other edges
- *Heavy path*: Maximal path of heavy edges

[

]

*Key insight*: Any root-to-leaf path has at most O(log n) light edges. So any path between two nodes crosses at most O(log n) chains.

## Centroid and Centroid Decomposition

A *centroid* of a tree is a node whose removal leaves no subtree with more than n/2 nodes. Every tree has at least one centroid.


```cpp
int find_centroid(int u, int parent, int tree_size) {
    for (int v : adj[u]) {
        if (v != parent && !removed[v]) {
            if (subtree[v] > tree_size / 2) {
                return find_centroid(v, u, tree_size);
            }
        }
    }
    return u;
}
```


*Centroid Decomposition*: Recursively find centroids, building a "centroid tree" of height O(log n). This is powerful for path-related queries.

[

]

## Small-to-Large Merging

When merging data structures from children to parent, *always merge the smaller into the larger*. This ensures each element is moved at most O(log n) times total.


```cpp
void dfs(int u, int parent) {
    for (int v : adj[u]) {
        if (v == parent) continue;
        dfs(v, u);

        // Merge smaller into larger
        if (data[v].size() > data[u].size()) {
            swap(data[u], data[v]);
        }
        for (auto& x : data[v]) {
            data[u].insert(x);
        }
        data[v].clear();
    }

    data[u].insert(value[u]);
    answer[u] = data[u].size();  // e.g., distinct count
}
```


*Why O(n log n) total?* Each time an element is moved, the set size at least doubles. So each element moves at most O(log n) times.

## Summary of Tree Techniques

[

- *Technique*
- *Complexity*
- *Use Case*
- DFS/BFS Traversal
- $O(n)$
- Basic tree exploration
- Subtree Size
- $O(n)$
- Foundation for tree DP
- Tree Diameter
- $O(n)$
- Longest path in tree
- Euler Tour
- $O(n)$ build, $O(log n)$ query
- Subtree queries as range queries
- Binary Lifting
- $O(n log n)$ build, $O(log n)$ query
- k-th ancestor queries
- LCA
- $O(n log n)$ build, $O(log n)$ query
- Lowest common ancestor, distances
- Rerooting
- $O(n)$
- Compute answer for each node as root
- Heavy-Light Decomposition
- $O(n log n)$ build, $O(log^2 n)$ query
- Path queries with updates
- Centroid Decomposition
- $O(n log n)$
- Path counting, distance queries
- Small-to-Large
- $O(n log n)$
- Merging subtree data (distinct colors)

]
