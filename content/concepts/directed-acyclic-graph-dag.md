---
draft: false
title: "Directed Acyclic Graph (DAG)"
weight: 28
---

A *directed acyclic graph (DAG)* is a directed graph that contains no cycles. In simpler terms, if you start at any node and follow the directed edges, you can never return to the same node.

To understand this better, let's look at some examples:

*Example of a DAG:*


```
    1 → 2 → 4
    ↓   ↓
    3 → 5
```


In this graph, there's no way to follow the arrows and come back to where you started. This is a DAG.

*Example of a graph that is NOT a DAG:*


```
    1 → 2 → 4
    ↓   ↓   ↓
    3 → 5 → 1
```


Here, you can follow the path $1 \rightarrow 2 \rightarrow 4 \rightarrow 1$, which creates a cycle. This is not a DAG.

DAGs are extremely useful in real-world applications:
- *Task scheduling:* If task A must be done before task B, we can represent this as an edge $A \rightarrow B$.
- *Course prerequisites:* If you must take Calculus I before Calculus II, we have an edge from Calculus I to Calculus II.
- *Build systems:* In programming, if file A depends on file B, we need to compile B before A.
