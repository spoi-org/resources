---
draft: false
title: "Counting Paths"
editorial:
  platform: "CSES"
  category: "Tree Algorithms"
  name: "Counting Paths"
---

*Editorial written by asphalt.*

[Counting Paths — CSES](https://cses.fi/problemset/task/1136)

## Solution

**Note: [binary lifting](https://resources.spoi.org.in/techniques/binary-lifting/) and [difference arrays](https://resources.spoi.org.in/techniques/static-range-queries/when-inverses-exist/difference-arrays/) are prerequisites.**

The naive solution would be to traverse the path from $u$ to $v$ for every query and increment the answer of every node on the path. This would have a worst-case complexity of $\mathcal{O}(NM)$.

If we had an array, we could have simply used difference arrays to solve the problem. But what we have is a tree, so things are a little trickier. We somehow want to use the same ideas as that of an array and solve the problem.

### Extending difference arrays to trees

Let's root our tree at node $1$ and create an array $\mathrm{diff}$ of size $N+1$, initially filled with zeroes, where $\mathrm{diff}[u]$ corresponds to node $u$.

In an array, we propagate values from left to right by computing prefix sums. Can we do something similar on a tree?

Well, we can propagate values upwards towards the root by computing subtree sums.

Let $\mathrm{dp}[u]$ be the sum of all values of $\mathrm{diff}$ in the subtree of $u$.

$$
\mathrm{dp}[u] = \mathrm{diff}[u] + \sum_{v \text{ is a child of } u} \mathrm{dp}[v]
$$

Let's take an example.

In the following diagrams, the number inside each node denotes its index and its colour denotes its subtree sum.

<div style="display:flex;justify-content:center;margin:1.5rem 0">
  <svg role="img" viewBox="0 0 320 42" width="100%" style="max-width:320px;height:auto" aria-label="Subtree sums 0, 1 and 2, shown from unfilled to dark blue.">
    <circle cx="22" cy="21" r="11" stroke="currentColor" stroke-width="1.5" fill="none" />
    <text x="42" y="26" font-size="13" fill="currentColor">Sum = 0</text>
    <circle cx="130" cy="21" r="11" stroke="currentColor" stroke-width="1.5" fill="#93c5fd" />
    <text x="150" y="26" font-size="13" fill="currentColor">Sum = 1</text>
    <circle cx="238" cy="21" r="11" stroke="currentColor" stroke-width="1.5" fill="#2563eb" />
    <text x="258" y="26" font-size="13" fill="currentColor">Sum = 2</text>
  </svg>
</div>

Suppose we perform $\mathrm{diff}[6] \mathrel{+}= 1$ and compute the subtree sums.

<div style="display:flex;justify-content:center;margin:1.5rem 0">
  <svg role="img" viewBox="0 0 340 250" width="100%" style="max-width:320px;height:auto" aria-label="Nodes 6, 5, 2 and 1 each receive one.">
    <path d="M159 35L101 85M181 35L239 85M81 106L44 154M99 106L136 154M136 176L99 224M154 176L191 224" stroke="currentColor" stroke-width="1.8" opacity="0.7" fill="none" />
    <circle cx="170" cy="25" r="14" stroke="currentColor" stroke-width="1.5" fill="#93c5fd" />
    <text x="170" y="30" text-anchor="middle" font-size="14" fill="#172033">1</text>
    <circle cx="90" cy="95" r="14" stroke="currentColor" stroke-width="1.5" fill="#93c5fd" />
    <text x="90" y="100" text-anchor="middle" font-size="14" fill="#172033">2</text>
    <circle cx="250" cy="95" r="14" stroke="currentColor" stroke-width="1.5" fill="none" />
    <text x="250" y="100" text-anchor="middle" font-size="14" fill="currentColor">3</text>
    <circle cx="35" cy="165" r="14" stroke="currentColor" stroke-width="1.5" fill="none" />
    <text x="35" y="170" text-anchor="middle" font-size="14" fill="currentColor">4</text>
    <circle cx="145" cy="165" r="14" stroke="currentColor" stroke-width="1.5" fill="#93c5fd" />
    <text x="145" y="170" text-anchor="middle" font-size="14" fill="#172033">5</text>
    <circle cx="90" cy="235" r="14" stroke="currentColor" stroke-width="1.5" fill="#93c5fd" />
    <text x="90" y="240" text-anchor="middle" font-size="14" fill="#172033">6</text>
    <circle cx="200" cy="235" r="14" stroke="currentColor" stroke-width="1.5" fill="none" />
    <text x="200" y="240" text-anchor="middle" font-size="14" fill="currentColor">7</text>
  </svg>
</div>

Observe that all nodes on the path from $6$ to the root get a contribution of $1$, as $6$ lies in the subtree of all its ancestors.

But what if we only wanted to add $1$ to all nodes on the path from $6$ to $2$?

Recall that in difference arrays, we subtracted $x$ from $\mathrm{diff}[r+1]$ to cancel the effect of the prefix sum beyond $r$.

Similarly, here we can simply subtract $1$ from $\mathrm{diff}[\mathrm{parent}[2]]$ to cancel the contribution beyond $2$.

<div style="display:flex;justify-content:center;margin:1.5rem 0">
  <svg role="img" viewBox="0 0 340 250" width="100%" style="max-width:320px;height:auto" aria-label="Only nodes 6, 5 and 2 receive one.">
    <path d="M159 35L101 85M181 35L239 85M81 106L44 154M99 106L136 154M136 176L99 224M154 176L191 224" stroke="currentColor" stroke-width="1.8" opacity="0.7" fill="none" />
    <circle cx="170" cy="25" r="14" stroke="currentColor" stroke-width="1.5" fill="none" />
    <text x="170" y="30" text-anchor="middle" font-size="14" fill="currentColor">1</text>
    <circle cx="90" cy="95" r="14" stroke="currentColor" stroke-width="1.5" fill="#93c5fd" />
    <text x="90" y="100" text-anchor="middle" font-size="14" fill="#172033">2</text>
    <circle cx="250" cy="95" r="14" stroke="currentColor" stroke-width="1.5" fill="none" />
    <text x="250" y="100" text-anchor="middle" font-size="14" fill="currentColor">3</text>
    <circle cx="35" cy="165" r="14" stroke="currentColor" stroke-width="1.5" fill="none" />
    <text x="35" y="170" text-anchor="middle" font-size="14" fill="currentColor">4</text>
    <circle cx="145" cy="165" r="14" stroke="currentColor" stroke-width="1.5" fill="#93c5fd" />
    <text x="145" y="170" text-anchor="middle" font-size="14" fill="#172033">5</text>
    <circle cx="90" cy="235" r="14" stroke="currentColor" stroke-width="1.5" fill="#93c5fd" />
    <text x="90" y="240" text-anchor="middle" font-size="14" fill="#172033">6</text>
    <circle cx="200" cy="235" r="14" stroke="currentColor" stroke-width="1.5" fill="none" />
    <text x="200" y="240" text-anchor="middle" font-size="14" fill="currentColor">7</text>
  </svg>
</div>

This is exactly what we wanted!

So in general, if we want to add $1$ to all nodes on the path from $u$ to some ancestor $v$, all we need to do is:

```cpp
diff[u]++;
if (v != 1) diff[parent[v]]--;
```

### Updating arbitrary paths

But what if neither of the two nodes is an ancestor of the other?

Well, this is where LCA comes in.

Let $l = \mathrm{LCA}(u,v)$ and $p$ be the parent of $l$.

Observe that every simple path from $u$ to $v$ can be broken into two paths:

- The path from $u$ to $l$.
- The path from $v$ to $l$.

We already know how to update both of these paths. However, we need to be careful as $l$ belongs to both of them.

Let's consider the same tree again, with all values of $\mathrm{diff}$ initially set to $0$.

Suppose we want to add $1$ to all nodes on the path from $4$ to $6$.

<div style="display:flex;justify-content:center;margin:1.5rem 0">
  <svg role="img" viewBox="0 0 340 265" width="100%" style="max-width:320px;height:auto" aria-label="Endpoints 4 and 6 have LCA 2, whose parent is 1.">
    <path d="M159 35L101 85M181 35L239 85M81 106L44 154M99 106L136 154M136 176L99 224M154 176L191 224" stroke="currentColor" stroke-width="1.8" opacity="0.7" fill="none" />
    <circle cx="170" cy="25" r="14" stroke="currentColor" stroke-width="1.5" fill="none" />
    <text x="170" y="30" text-anchor="middle" font-size="14" fill="currentColor">1</text>
    <circle cx="90" cy="95" r="14" stroke="currentColor" stroke-width="1.5" fill="none" />
    <text x="90" y="100" text-anchor="middle" font-size="14" fill="currentColor">2</text>
    <circle cx="250" cy="95" r="14" stroke="currentColor" stroke-width="1.5" fill="none" />
    <text x="250" y="100" text-anchor="middle" font-size="14" fill="currentColor">3</text>
    <circle cx="35" cy="165" r="14" stroke="currentColor" stroke-width="1.5" fill="none" />
    <text x="35" y="170" text-anchor="middle" font-size="14" fill="currentColor">4</text>
    <circle cx="145" cy="165" r="14" stroke="currentColor" stroke-width="1.5" fill="none" />
    <text x="145" y="170" text-anchor="middle" font-size="14" fill="currentColor">5</text>
    <circle cx="90" cy="235" r="14" stroke="currentColor" stroke-width="1.5" fill="none" />
    <text x="90" y="240" text-anchor="middle" font-size="14" fill="currentColor">6</text>
    <circle cx="200" cy="235" r="14" stroke="currentColor" stroke-width="1.5" fill="none" />
    <text x="200" y="240" text-anchor="middle" font-size="14" fill="currentColor">7</text>
    <text x="194" y="30" fill="currentColor" font-style="italic" opacity=".8">p</text>
    <text x="64" y="99" fill="currentColor" font-style="italic" opacity=".8">l</text>
    <text x="10" y="170" fill="currentColor" font-style="italic" opacity=".8">u</text>
    <text x="64" y="240" fill="currentColor" font-style="italic" opacity=".8">v</text>
  </svg>
</div>

Here, $u=4$, $v=6$, $l=2$ and $p=1$.

Let's first perform:

```cpp
diff[u]++;
diff[v]++;
```

If we were to compute the subtree sums now, we would get:

<div style="display:flex;justify-content:center;margin:1.5rem 0">
  <svg role="img" viewBox="0 0 340 250" width="100%" style="max-width:320px;height:auto" aria-label="Nodes 1 and 2 receive two. Nodes 4, 5 and 6 receive one.">
    <path d="M159 35L101 85M181 35L239 85M81 106L44 154M99 106L136 154M136 176L99 224M154 176L191 224" stroke="currentColor" stroke-width="1.8" opacity="0.7" fill="none" />
    <circle cx="170" cy="25" r="14" stroke="currentColor" stroke-width="1.5" fill="#2563eb" />
    <text x="170" y="30" text-anchor="middle" font-size="14" fill="white">1</text>
    <circle cx="90" cy="95" r="14" stroke="currentColor" stroke-width="1.5" fill="#2563eb" />
    <text x="90" y="100" text-anchor="middle" font-size="14" fill="white">2</text>
    <circle cx="250" cy="95" r="14" stroke="currentColor" stroke-width="1.5" fill="none" />
    <text x="250" y="100" text-anchor="middle" font-size="14" fill="currentColor">3</text>
    <circle cx="35" cy="165" r="14" stroke="currentColor" stroke-width="1.5" fill="#93c5fd" />
    <text x="35" y="170" text-anchor="middle" font-size="14" fill="#172033">4</text>
    <circle cx="145" cy="165" r="14" stroke="currentColor" stroke-width="1.5" fill="#93c5fd" />
    <text x="145" y="170" text-anchor="middle" font-size="14" fill="#172033">5</text>
    <circle cx="90" cy="235" r="14" stroke="currentColor" stroke-width="1.5" fill="#93c5fd" />
    <text x="90" y="240" text-anchor="middle" font-size="14" fill="#172033">6</text>
    <circle cx="200" cy="235" r="14" stroke="currentColor" stroke-width="1.5" fill="none" />
    <text x="200" y="240" text-anchor="middle" font-size="14" fill="currentColor">7</text>
  </svg>
</div>

Observe that $l$ gets a contribution of $2$, as both $u$ and $v$ lie in its subtree. For the same reason, all ancestors of $l$ also get a contribution of $2$.

Since we want to count $l$ only once, let's perform:

```cpp
diff[l]--;
```

<div style="display:flex;justify-content:center;margin:1.5rem 0">
  <svg role="img" viewBox="0 0 340 250" width="100%" style="max-width:320px;height:auto" aria-label="Nodes 1, 2, 4, 5 and 6 each receive one.">
    <path d="M159 35L101 85M181 35L239 85M81 106L44 154M99 106L136 154M136 176L99 224M154 176L191 224" stroke="currentColor" stroke-width="1.8" opacity="0.7" fill="none" />
    <circle cx="170" cy="25" r="14" stroke="currentColor" stroke-width="1.5" fill="#93c5fd" />
    <text x="170" y="30" text-anchor="middle" font-size="14" fill="#172033">1</text>
    <circle cx="90" cy="95" r="14" stroke="currentColor" stroke-width="1.5" fill="#93c5fd" />
    <text x="90" y="100" text-anchor="middle" font-size="14" fill="#172033">2</text>
    <circle cx="250" cy="95" r="14" stroke="currentColor" stroke-width="1.5" fill="none" />
    <text x="250" y="100" text-anchor="middle" font-size="14" fill="currentColor">3</text>
    <circle cx="35" cy="165" r="14" stroke="currentColor" stroke-width="1.5" fill="#93c5fd" />
    <text x="35" y="170" text-anchor="middle" font-size="14" fill="#172033">4</text>
    <circle cx="145" cy="165" r="14" stroke="currentColor" stroke-width="1.5" fill="#93c5fd" />
    <text x="145" y="170" text-anchor="middle" font-size="14" fill="#172033">5</text>
    <circle cx="90" cy="235" r="14" stroke="currentColor" stroke-width="1.5" fill="#93c5fd" />
    <text x="90" y="240" text-anchor="middle" font-size="14" fill="#172033">6</text>
    <circle cx="200" cy="235" r="14" stroke="currentColor" stroke-width="1.5" fill="none" />
    <text x="200" y="240" text-anchor="middle" font-size="14" fill="currentColor">7</text>
  </svg>
</div>

Now $l$ gets a contribution of $1$ and so do all its ancestors. But we don't want to add anything to the ancestors of $l$.

So we simply perform:

```cpp
diff[p]--;
```

<div style="display:flex;justify-content:center;margin:1.5rem 0">
  <svg role="img" viewBox="0 0 340 250" width="100%" style="max-width:320px;height:auto" aria-label="Only nodes 4, 2, 5 and 6 receive one.">
    <path d="M159 35L101 85M181 35L239 85M81 106L44 154M99 106L136 154M136 176L99 224M154 176L191 224" stroke="currentColor" stroke-width="1.8" opacity="0.7" fill="none" />
    <circle cx="170" cy="25" r="14" stroke="currentColor" stroke-width="1.5" fill="none" />
    <text x="170" y="30" text-anchor="middle" font-size="14" fill="currentColor">1</text>
    <circle cx="90" cy="95" r="14" stroke="currentColor" stroke-width="1.5" fill="#93c5fd" />
    <text x="90" y="100" text-anchor="middle" font-size="14" fill="#172033">2</text>
    <circle cx="250" cy="95" r="14" stroke="currentColor" stroke-width="1.5" fill="none" />
    <text x="250" y="100" text-anchor="middle" font-size="14" fill="currentColor">3</text>
    <circle cx="35" cy="165" r="14" stroke="currentColor" stroke-width="1.5" fill="#93c5fd" />
    <text x="35" y="170" text-anchor="middle" font-size="14" fill="#172033">4</text>
    <circle cx="145" cy="165" r="14" stroke="currentColor" stroke-width="1.5" fill="#93c5fd" />
    <text x="145" y="170" text-anchor="middle" font-size="14" fill="#172033">5</text>
    <circle cx="90" cy="235" r="14" stroke="currentColor" stroke-width="1.5" fill="#93c5fd" />
    <text x="90" y="240" text-anchor="middle" font-size="14" fill="#172033">6</text>
    <circle cx="200" cy="235" r="14" stroke="currentColor" stroke-width="1.5" fill="none" />
    <text x="200" y="240" text-anchor="middle" font-size="14" fill="currentColor">7</text>
  </svg>
</div>

And we are done! Only the nodes on the path $4 \to 2 \to 5 \to 6$ get a contribution of $1$.

Thus, for every query $(u,v)$, all we need to do is:

```cpp
int l = lca(u, v);

diff[u]++;
diff[v]++;
diff[l]--;
if (l != 1) diff[parent[l]]--;
```

Note that this also works when one node is an ancestor of the other, or when $u=v$.

### Computing the final answer

Just like in difference arrays, we can perform all the updates first and compute the subtree sums only once at the very end.

We can compute the subtree sums in the $\mathrm{diff}$ array itself using a single DFS.

```cpp
void dfs(int u, int p) {
    for (int v : adj[u]) {
        if (v == p) continue;
        dfs(v, u);
        diff[u] += diff[v];
    }
}
```

Observe that we add $\mathrm{diff}[v]$ to $\mathrm{diff}[u]$ after the recursive call, as we want to compute the subtree sums of the children first.

Finally, $\mathrm{diff}[u]$ gives us the number of paths containing node $u$.

Preprocessing for binary lifting takes $\mathcal{O}(N\log N)$ time. Each query takes $\mathcal{O}(\log N)$ time to find the LCA and $\mathcal{O}(1)$ time to perform the updates. Computing the subtree sums takes $\mathcal{O}(N)$ time.

The overall time complexity is $\mathcal{O}((N+M)\log N)$ and the space complexity is $\mathcal{O}(N\log N)$.

## Implementation

[Editorial author's implementation](https://cses.fi/paste/7d55602ace4f6c5312ce8eb/)
```cpp
ll LOG = 18;
ll n;
vector<vll> par, adj;
vll dep, a, dp;
void dfs(ll node = 1, ll p = 0) {
    for (ll v : adj[node]) {
        if (v != p) {
            dep[v] = dep[node] + 1;
            par[v][0] = node;
            for (ll i = 1; i < LOG; i++) {
                par[v][i] = par[par[v][i - 1]][i - 1];
            }
            dfs(v, node);
        }
    }
}
ll lca(ll u, ll v) {
    if (dep[u] < dep[v]) {
        swap(u, v);
    }
    ll k = dep[u] - dep[v];
    for (ll i = LOG - 1; i >= 0; i--) {
        if (k & (1 << i)) {
            u = par[u][i];
        }
    }
    if (u == v) return u;
    for (ll i = LOG - 1; i >= 0; i--) {
        if (par[u][i] != par[v][i]) {
            u = par[u][i];
            v = par[v][i];
        }
    }
    return par[u][0];
}
void dfs_dp(ll node = 1, ll p = 0) {
    dp[node] = a[node];
    for (ll v : adj[node]) {
        if (v != p) {
            dfs_dp(v, node);
            dp[node] += dp[v];
        }
    }
}
void solve() {
    ll m;
    cin >> n >> m;
    par.resize(n + 1, vll(LOG));
    dep.resize(n + 1);
    a.resize(n + 1);
    dp.resize(n + 1);
    adj.resize(n + 1);
    for (int i = 2; i <= n; i++) {
        ll u, v;
        cin >> u >> v;
        adj[u].pb(v);
        adj[v].pb(u);
    }
    dfs();
    while (m--) {
        ll u, v;
        cin >> u >> v;
        ll l = lca(u, v);
        ll p = par[l][0];
        a[u] += 1;
        a[v] += 1;
        a[l] -= 1;
        if (p != 0) a[p] -= 1;
    }
    dfs_dp();
    for (int i = 1; i <= n; i++) {
        cout << dp[i] << ' ';
    }
}
```
