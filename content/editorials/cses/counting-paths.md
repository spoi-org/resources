---
draft: false
title: "Counting Paths"
editorial:
  platform: "CSES"
  category: "Tree Algorithms"
  name: "Counting Paths"
---

*Editorial written by asphalt.*

{{< problem "cses-counting-paths" >}}

## Solution

**Note: [binary lifting](https://resources.spoi.org.in/techniques/binary-lifting/) and [difference arrays](https://resources.spoi.org.in/techniques/static-range-queries/when-inverses-exist/difference-arrays/) are prerequisites.**

If we had an array, we could use difference arrays. But what we have is a tree. How do we use the same idea here?

### Extending difference arrays to trees

Let's root the tree at node $1$. Let $a[u]$ be the difference value stored at node $u$, initially $0$.

In an array, we take prefix sums from left to right. On a tree, let's go upwards from the leaves towards the root. Each node receives the sums from all its children, so we get

$$
\mathrm{dp}[u] = a[u] + \sum_{v \text{ is a child of } u} \mathrm{dp}[v].
$$

In other words, $\mathrm{dp}[u]$ is the sum of $a$ over the subtree of $u$. In the diagrams, the number is the node index and the colour shows its subtree sum.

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

**Adding $1$ at node $6$.** The contribution goes all the way up to the root.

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

**Stopping at node $2$.** Just as we subtract $1$ at $r+1$ in a difference array, we subtract $1$ at the parent of $2$, i.e. node $1$.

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

### Updating arbitrary paths

Every simple path from $u$ to $v$ can be broken into two paths meeting at $l = \mathrm{LCA}(u,v)$. Let $p$ be the parent of $l$.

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

Here $u=4$, $v=6$, $l=2$ and $p=1$. We want to count $l$ only once. So let's take the path from $u$ up to $l$ and the path from $v$ up to, but excluding, $l$.

- Starting at $u$, we add $1$ at $u$ and subtract $1$ at $p$.
- Starting at $v$, we add $1$ at $v$ and subtract $1$ at $l$.

Here's what the subtree sums would look like after each update, starting with all zeroes.

**Add $1$ at both endpoints.** Both contributions reach $l$ and its ancestors.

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

**Subtract $1$ at $l$.** This cancels one of the two contributions from $l$ upwards.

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

**Subtract $1$ at $p$.** Only the path $4 \to 2 \to 5 \to 6$ remains.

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

If $l$ is the root, it has no parent, so we skip the last subtraction.

### Computing the final answer

Just like in difference arrays, we can perform the four updates for all queries first and compute the subtree sums once at the very end.

We need to process the children before their parent. We can do this by going through the DFS order in reverse. Finally, $\mathrm{dp}[u]$ gives us the number of paths containing node $u$.

Binary lifting takes $\mathcal{O}(N\log N)$ preprocessing and $\mathcal{O}(\log N)$ per LCA query. The four updates take constant time per query and the final traversal takes $\mathcal{O}(N)$ time.

The overall time complexity is $\mathcal{O}((N+M)\log N)$ and the space complexity is $\mathcal{O}(N\log N)$.

## Implementation

```cpp
#include <bits/stdc++.h>
using namespace std;

using ll = long long;
using vll = vector<ll>;

constexpr int LOG = 18;
ll n;
vector<vll> par, adj;
vll dep, a, dp, order;

void dfs() {
  stack<ll> st;
  st.push(1);
  while (!st.empty()) {
    ll node = st.top();
    st.pop();
    order.push_back(node);
    for (ll v : adj[node]) {
      if (v == par[node][0])
        continue;
      dep[v] = dep[node] + 1;
      par[v][0] = node;
      for (int i = 1; i < LOG; i++) {
        par[v][i] = par[par[v][i - 1]][i - 1];
      }
      st.push(v);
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
  if (u == v)
    return u;
  for (ll i = LOG - 1; i >= 0; i--) {
    if (par[u][i] != par[v][i]) {
      u = par[u][i];
      v = par[v][i];
    }
  }
  return par[u][0];
}

void dfs_dp() {
  dp = a;
  for (int i = n - 1; i > 0; i--) {
    ll v = order[i];
    dp[par[v][0]] += dp[v];
  }
}

void solve() {
  ll m;
  cin >> n >> m;
  par.resize(n + 1, vll(LOG));
  dep.resize(n + 1);
  a.resize(n + 1);
  adj.resize(n + 1);
  for (int i = 2; i <= n; i++) {
    ll u, v;
    cin >> u >> v;
    adj[u].push_back(v);
    adj[v].push_back(u);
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
    if (p != 0)
      a[p] -= 1;
  }
  dfs_dp();
  for (int i = 1; i <= n; i++) {
    cout << dp[i] << ' ';
  }
}

int main() {
  ios::sync_with_stdio(false);
  cin.tie(nullptr);
  solve();
}
```
