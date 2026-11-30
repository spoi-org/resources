---
draft: false
title: "Topological Sort"
weight: 29
---

A *topological sort* of a DAG is an ordering of all the vertices such that for every directed edge $u \rightarrow v$, vertex $u$ comes before vertex $v$ in the ordering.

Think of it like this: if you have tasks with dependencies, a topological sort gives you a valid order to complete all tasks while respecting all dependencies.

*Important note:* Topological sort only exists for DAGs. If your graph has a cycle, there's no valid topological ordering.

For example, consider this DAG representing course prerequisites:


```
    Calculus I → Calculus II → Differential Equations
         ↓
    Linear Algebra
         ↓
    Machine Learning
```


A valid topological sort could be:
$
  ["Calculus I", "Calculus II", "Linear Algebra", "Differential Equations", "Machine Learning"]
$

Or it could also be:
$
  ["Calculus I", "Linear Algebra", "Calculus II", "Differential Equations", "Machine Learning"]
$

Both are valid because Linear Algebra only depends on Calculus I, and it doesn't matter if you take it before or after Calculus II.

## Properties of Topological Sort

Here are some key properties:

1. A topological sort is *not unique*. There can be multiple valid orderings.
2. A graph has a topological sort *if and only if* it is a DAG.
3. If the graph has $n$ vertices, the topological sort will contain all $n$ vertices exactly once.
