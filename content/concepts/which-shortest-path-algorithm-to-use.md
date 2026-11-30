---
draft: false
title: "Which shortest path algorithm to use?"
weight: 25
---

*Use Dijkstra when:*
- All edge weights are *non-negative*
- You need shortest path from one source to all nodes
- Graph is sparse or medium-sized

*Use Bellman-Ford when:*
- There are *negative edge weights*
- You need to *detect negative cycles*
- Graph is small enough for $O(V \cdot E)$

*Use Floyd-Warshall when:*
- You need shortest paths between *all pairs* of nodes
- Graph is small (up to ~500 nodes for $O(n^3)$)

*Use BFS when:*
- Graph is *unweighted* (all edges cost 1)

Algorithm Comparison:
- *Dijkstra*: $O((V + E) log V)$ - single source, no negative edges
- *Bellman-Ford*: $O(V \cdot E)$ - single source, handles negative edges
- *Floyd-Warshall*: $O(V^3)$ - all pairs
- *BFS*: $O(V + E)$ - unweighted graphs only
