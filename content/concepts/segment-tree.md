---
draft: false
title: "Segment Tree"
weight: 37
---

## When to Use Segment Trees

Use a segment tree when you need:
- *Range queries with updates*: Query any range while also modifying elements
- *Complex operations*: Min, max, GCD, sum, product, etc.
- *Range updates*: Update entire ranges efficiently (with lazy propagation)

Segment Tree vs Other Structures:
- *Prefix sum*: Use when there are no updates (faster, simpler)
- *Fenwick Tree (BIT)*: Use for sum queries only (less code, same complexity)
- *Segment Tree*: Use for any associative operation, or when you need range updates
- *Sparse Table*: Use for idempotent operations (min/max) with no updates ($O(1)$ query)

Common problem patterns:
- "Query range [l,r] for min/max/sum/gcd, then update elements"
- "Add/set values in range [l,r], then query ranges"
- "Count elements satisfying condition in range"

In the previous section, we learned about Binary Indexed Trees (Fenwick Trees) which can handle range sum queries and point updates in $O(log n)$ time. However, what if we want to perform more complex operations? What if we need to find the minimum, maximum, or GCD of elements in a range? Or what if we need to update entire ranges at once?

This is where *segment trees* come in. A segment tree is a binary tree data structure that allows us to:
- Answer range queries (sum, min, max, GCD, etc.) in $O(log n)$ time
- Update a single element in $O(log n)$ time
- Update entire ranges in $O(log n)$ time (with lazy propagation)

The key idea is that each node in the segment tree represents an interval (or segment) of the array, and stores some information about that interval.

## Understanding the Structure

Let's look at an example array and see how a segment tree is built from it:

$
  "arr" = #arr.map(str).join(", ", last: ", ")
$

For a segment tree that computes range sums, the tree would look like this:

[

]

Each node contains:
- The *sum* of elements in its range (shown in the circle)
- The *range* it represents (shown below the node)

Notice how:
- Leaf nodes represent single elements: `[0,0]`, `[1,1]`, etc.
- Each parent node represents the union of its children's ranges
- The value at each node is the sum of values in its children nodes

## How Range Queries Work

Let's say we want to find the sum of elements from index 2 to 6 (inclusive). The query range is `[2,6]`.

[

]

To answer the query `sum(2, 6)`, we only need to look at the highlighted nodes:
- Node `[2,3]` with value 4 (covers indices 2 and 3)
- Node `[4,5]` with value 18 (covers indices 4 and 5)
- Node `[6,6]` with value -7 (covers index 6)

Answer: $4 + 18 + (-7) = 15$

Instead of checking all 5 elements, we only visited 3 nodes! This is the power of segment trees.

## Building the Segment Tree (Recursive)

The segment tree is typically stored in an array. For an array of size $n$, we need an array of size $4n$ for the segment tree (this ensures enough space even in the worst case).

The tree uses 1-based indexing where:
- Node at index `i` has left child at `2*i` and right child at `2*i + 1`
- The root is at index 1

Here's how we build the tree recursively:


```cpp
#include <bits/stdc++.h>
using namespace std;

int n;
vector<int> arr;
vector<int> seg;

void build(int node, int start, int end) {
  if (start == end) {
    // Leaf node - store the array element
    seg[node] = arr[start];
  } else {
    int mid = (start + end) / 2;
    int left_child = 2 * node;
    int right_child = 2 * node + 1;
    
    // Recursively build left and right subtrees
    build(left_child, start, mid);
    build(right_child, mid + 1, end);
    
    // Internal node stores the sum of its children
    seg[node] = seg[left_child] + seg[right_child];
  }
}

int main() {
  cin >> n;
  arr.resize(n);
  seg.resize(4 * n);
  
  for (int i = 0; i < n; i++)
    cin >> arr[i];
  
  build(1, 0, n - 1); // Build tree starting at root (node 1)
  
  return 0;
}
```


Let's trace through building the tree for our example array:

*Step 1:* Start with `build(1, 0, 7)` (root node)

[

]

*Step 2:* Recursively build left child `build(2, 0, 3)`

[

]

*Step 3:* Continue recursing until we hit leaf nodes, then build back up

[

]

The leaves `[0,0]` and `[1,1]` are filled with values 5 and -6. Then node `[0,1]` is computed as $5 + (-6) = -1$.

## Range Query (Recursive)

To query the sum in a range `[L, R]`, we recursively traverse the tree:


```cpp
int query(int node, int start, int end, int L, int R) {
  // Case 1: Range represented by node is completely outside [L, R]
  if (R < start || end < L)
    return 0; // Return identity value (0 for sum)
  
  // Case 2: Range represented by node is completely inside [L, R]
  if (L <= start && end <= R)
    return seg[node];
  
  // Case 3: Range represented by node is partially inside [L, R]
  int mid = (start + end) / 2;
  int left_child = 2 * node;
  int right_child = 2 * node + 1;
  
  int left_sum = query(left_child, start, mid, L, R);
  int right_sum = query(right_child, mid + 1, end, L, R);
  
  return left_sum + right_sum;
}
```


Let's trace `query(1, 0, 7, 2, 6)` (sum from index 2 to 6):

*Step 1:* At root `[0,7]` - partially overlaps, so recurse

[

]

*Step 2:* At `[0,3]` - partially overlaps. At `[4,7]` - partially overlaps.

[

]

*Step 3:* Final nodes accessed:
- `[0,1]` is outside `[2,6]` → return 0
- `[2,3]` is inside `[2,6]` → return 4
- `[4,5]` is inside `[2,6]` → return 18
- `[6,7]` partially overlaps → recurse further

[

]

Green nodes are returned: $4 + 18 + (-7) = 15$ ✓

## Point Update (Recursive)

To update a single element at index `idx` with a new value:


```cpp
void update(int node, int start, int end, int idx, int val) {
  if (start == end) {
    // Leaf node - update the value
    arr[idx] = val;
    seg[node] = val;
  } else {
    int mid = (start + end) / 2;
    int left_child = 2 * node;
    int right_child = 2 * node + 1;
    
    // Update the appropriate child
    if (idx <= mid)
      update(left_child, start, mid, idx, val);
    else
      update(right_child, mid + 1, end, idx, val);
    
    // Recalculate this node's value
    seg[node] = seg[left_child] + seg[right_child];
  }
}
```


Let's trace `update(1, 0, 7, 4, 20)` (change `arr[4]` from 12 to 20):

*Before update:*

[

]

*After update - path to index 4 is updated:*

[

]

Notice how only the nodes on the path from root to the updated leaf change (highlighted in red). The change is $+8$, so:
- `[4,4]`: $12 → 20$ (+8)
- `[4,5]`: $18 → 26$ (+8)
- `[4,7]`: $11 → 19$ (+8)
- `[0,7]`: $14 → 22$ (+8)

## Complete Implementation (Recursive)


```cpp
#include <bits/stdc++.h>
using namespace std;

int n;
vector<int> arr;
vector<int> seg;

void build(int node, int start, int end) {
  if (start == end) {
    seg[node] = arr[start];
  } else {
    int mid = (start + end) / 2;
    build(2 * node, start, mid);
    build(2 * node + 1, mid + 1, end);
    seg[node] = seg[2 * node] + seg[2 * node + 1];
  }
}

void update(int node, int start, int end, int idx, int val) {
  if (start == end) {
    arr[idx] = val;
    seg[node] = val;
  } else {
    int mid = (start + end) / 2;
    if (idx <= mid)
      update(2 * node, start, mid, idx, val);
    else
      update(2 * node + 1, mid + 1, end, idx, val);
    seg[node] = seg[2 * node] + seg[2 * node + 1];
  }
}

int query(int node, int start, int end, int L, int R) {
  if (R < start || end < L)
    return 0;
  if (L <= start && end <= R)
    return seg[node];
  
  int mid = (start + end) / 2;
  int left_sum = query(2 * node, start, mid, L, R);
  int right_sum = query(2 * node + 1, mid + 1, end, L, R);
  return left_sum + right_sum;
}

int main() {
  int q;
  cin >> n >> q;
  
  arr.resize(n);
  seg.resize(4 * n);
  
  for (int i = 0; i < n; i++)
    cin >> arr[i];
  
  build(1, 0, n - 1);
  
  for (int i = 0; i < q; i++) {
    int t;
    cin >> t;
    if (t == 1) {  // update queries
      int idx, val;
      cin >> idx >> val;
      update(1, 0, n - 1, idx, val);
    } else if (t == 2) {  // range sum queries
      int L, R;
      cin >> L >> R;
      cout << query(1, 0, n - 1, L, R) << endl;
    }
  }
  
  return 0;
}
```


Sample input:


```
8 6
5 -6 4 3 12 6 -7 -3
2 2 6
1 4 20
2 2 6
2 0 7
1 3 10
2 0 3
```


Output:


```
15
23
22
16
```


## Iterative Implementation

The recursive implementation is elegant, but we can also build segment trees iteratively. The iterative approach is often faster and uses less memory.

In the iterative version, we store the tree differently:
- Leaf nodes are at indices `[n, 2n)`
- Internal nodes are at indices `[1, n)`
- Parent of node `i` is at `i / 2`
- Children of node `i` are at `2*i` and `2*i + 1`


```cpp
#include <bits/stdc++.h>
using namespace std;

int n;
vector<int> seg;

void build() {
  // Internal nodes: combine children
  for (int i = n - 1; i > 0; i--)
    seg[i] = seg[2 * i] + seg[2 * i + 1];
}

void update(int idx, int val) {
  // Update leaf
  idx += n;  // Convert to tree index
  seg[idx] = val;
  
  // Update all ancestors
  for (idx /= 2; idx >= 1; idx /= 2)
    seg[idx] = seg[2 * idx] + seg[2 * idx + 1];
}

int query(int L, int R) {
  // Convert to tree indices
  L += n;
  R += n;
  
  int sum = 0;
  while (L <= R) {
    // If L is a right child, include it and move to parent's right
    if (L % 2 == 1) {
      sum += seg[L];
      L++;
    }
    // If R is a left child, include it and move to parent's left
    if (R % 2 == 0) {
      sum += seg[R];
      R--;
    }
    // Move to parents
    L /= 2;
    R /= 2;
  }
  return sum;
}

int main() {
  int q;
  cin >> n >> q;
  
  seg.resize(2 * n);
  
  // Read input directly into leaves [n, 2n)
  for (int i = 0; i < n; i++)
    cin >> seg[n + i];
  
  build();
  
  for (int i = 0; i < q; i++) {
    int t;
    cin >> t;
    if (t == 1) {
      int idx, val;
      cin >> idx >> val;
      update(idx, val);
    } else if (t == 2) {
      int L, R;
      cin >> L >> R;
      cout << query(L, R) << endl;
    }
  }
  
  return 0;
}
```


The iterative query works by moving inward from both ends:
- If left boundary is a right child, we can't include its sibling, so add it and move right
- If right boundary is a left child, we can't include its sibling, so add it and move left
- Move both boundaries up to their parents

## Other Operations (Min/Max/GCD)

Segment trees aren't limited to sums! You can perform any *associative* operation. Here's a minimum segment tree:


```cpp
const int INF = 1e9;

void build(int node, int start, int end) {
  if (start == end) {
    seg[node] = arr[start];
  } else {
    int mid = (start + end) / 2;
    build(2 * node, start, mid);
    build(2 * node + 1, mid + 1, end);
    seg[node] = min(seg[2 * node], seg[2 * node + 1]);  // MIN instead of +
  }
}

int query(int node, int start, int end, int L, int R) {
  if (R < start || end < L)
    return INF;  // Return infinity for min queries
  if (L <= start && end <= R)
    return seg[node];
  
  int mid = (start + end) / 2;
  int left_min = query(2 * node, start, mid, L, R);
  int right_min = query(2 * node + 1, mid + 1, end, L, R);
  return min(left_min, right_min);  // MIN instead of +
}

void update(int node, int start, int end, int idx, int val) {
  if (start == end) {
    arr[idx] = val;
    seg[node] = val;
  } else {
    int mid = (start + end) / 2;
    if (idx <= mid)
      update(2 * node, start, mid, idx, val);
    else
      update(2 * node + 1, mid + 1, end, idx, val);
    seg[node] = min(seg[2 * node], seg[2 * node + 1]);  // MIN instead of +
  }
}
```


For maximum queries, use `max()` instead of `min()` and return `-INF` for out-of-range queries.

For GCD queries:


```cpp
int gcd(int a, int b) {
  return b == 0 ? a : gcd(b, a % b);
}

// In build and update:
seg[node] = gcd(seg[2 * node], seg[2 * node + 1]);

// In query:
if (R < start || end < L)
  return 0;  // GCD identity
// ... rest same, using gcd() instead of +
```


## Range Updates with Lazy Propagation

What if we want to update an entire range efficiently? For example, add 5 to all elements from index 2 to 6?

Without optimization, this would take $O(n log n)$ because we'd update each element individually. *Lazy propagation* allows us to do range updates in $O(log n)$.

The idea: when we update a range, we don't immediately update all affected nodes. Instead, we mark nodes as "lazy" and defer updates to their children until necessary.


```cpp
vector<int> lazy;  // lazy[i] = pending update for node i

void push(int node, int start, int end) {
  if (lazy[node] != 0) {
    // Apply pending update to this node
    seg[node] += (end - start + 1) * lazy[node];
    
    // If not a leaf, propagate to children
    if (start != end) {
      lazy[2 * node] += lazy[node];
      lazy[2 * node + 1] += lazy[node];
    }
    
    lazy[node] = 0;  // Clear lazy value
  }
}

void update_range(int node, int start, int end, int L, int R, int val) {
  push(node, start, end);  // Apply any pending updates
  
  if (R < start || end < L)
    return;  // No overlap
  
  if (L <= start && end <= R) {
    // Complete overlap - mark as lazy
    lazy[node] += val;
    push(node, start, end);  // Apply immediately to this node
    return;
  }
  
  // Partial overlap - recurse
  int mid = (start + end) / 2;
  update_range(2 * node, start, mid, L, R, val);
  update_range(2 * node + 1, mid + 1, end, L, R, val);
  
  push(2 * node, start, mid);
  push(2 * node + 1, mid + 1, end);
  seg[node] = seg[2 * node] + seg[2 * node + 1];
}

int query(int node, int start, int end, int L, int R) {
  push(node, start, end);  // Apply pending updates before querying
  
  if (R < start || end < L)
    return 0;
  if (L <= start && end <= R)
    return seg[node];
  
  int mid = (start + end) / 2;
  int left_sum = query(2 * node, start, mid, L, R);
  int right_sum = query(2 * node + 1, mid + 1, end, L, R);
  return left_sum + right_sum;
}
```


Example: Add 5 to range `[2, 6]`

[

]

Nodes with `[+5]` have lazy values. The actual values will be updated when we query or update those nodes later.

## Complete Lazy Propagation Example


```cpp
#include <bits/stdc++.h>
using namespace std;

int n;
vector<int> arr;
vector<long long> seg, lazy;

void build(int node, int start, int end) {
  if (start == end) {
    seg[node] = arr[start];
  } else {
    int mid = (start + end) / 2;
    build(2 * node, start, mid);
    build(2 * node + 1, mid + 1, end);
    seg[node] = seg[2 * node] + seg[2 * node + 1];
  }
}

void push(int node, int start, int end) {
  if (lazy[node] != 0) {
    seg[node] += (end - start + 1) * lazy[node];
    if (start != end) {
      lazy[2 * node] += lazy[node];
      lazy[2 * node + 1] += lazy[node];
    }
    lazy[node] = 0;
  }
}

void update_range(int node, int start, int end, int L, int R, int val) {
  push(node, start, end);
  if (R < start || end < L)
    return;
  
  if (L <= start && end <= R) {
    lazy[node] += val;
    push(node, start, end);
    return;
  }
  
  int mid = (start + end) / 2;
  update_range(2 * node, start, mid, L, R, val);
  update_range(2 * node + 1, mid + 1, end, L, R, val);
  
  push(2 * node, start, mid);
  push(2 * node + 1, mid + 1, end);
  seg[node] = seg[2 * node] + seg[2 * node + 1];
}

long long query(int node, int start, int end, int L, int R) {
  push(node, start, end);
  if (R < start || end < L)
    return 0;
  if (L <= start && end <= R)
    return seg[node];
  
  int mid = (start + end) / 2;
  long long left_sum = query(2 * node, start, mid, L, R);
  long long right_sum = query(2 * node + 1, mid + 1, end, L, R);
  return left_sum + right_sum;
}

int main() {
  int q;
  cin >> n >> q;
  
  arr.resize(n);
  seg.resize(4 * n);
  lazy.resize(4 * n);
  
  for (int i = 0; i < n; i++)
    cin >> arr[i];
  
  build(1, 0, n - 1);
  
  for (int i = 0; i < q; i++) {
    int t;
    cin >> t;
    if (t == 1) {  // range update
      int L, R, val;
      cin >> L >> R >> val;
      update_range(1, 0, n - 1, L, R, val);
    } else if (t == 2) {  // range query
      int L, R;
      cin >> L >> R;
      cout << query(1, 0, n - 1, L, R) << endl;
    }
  }
  
  return 0;
}
```


Sample input:


```
8 5
5 -6 4 3 12 6 -7 -3
2 2 6
1 2 6 5
2 2 6
2 0 7
1 0 7 -2
```


Output:


```
15
40
30
```


For the `std::` documentation on common segment tree use cases, there isn't a built-in implementation, but competitive programmers often use custom implementations like the ones shown above.

## Summary

Segment trees are powerful data structures that support:
- Range queries in $O(log n)$
- Point updates in $O(log n)$
- Range updates in $O(log n)$ (with lazy propagation)

They work for any associative operation: sum, min, max, GCD, XOR, etc.

Choose segment trees when:
- You need range queries and updates
- You need operations other than just sum (where BIT might suffice)
- You need range updates (use lazy propagation)

The recursive implementation is more intuitive, while the iterative version is often faster in practice. Both have their place in competitive programming!
