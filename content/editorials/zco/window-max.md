---
draft: false
title: 'Window Max'
editorial:
  platform: "ZCO"
  name: "Window Max"
---

{{< problem "zco-window-max" >}}

## Abridged problem statement

> Given an array $a$ of size $n$ (with $0\ \le a[i] \le 10^9$), find separately, for each subarray length $l \in [1, n]$, the sum of the maximum element in all subarrays of length $l$.

## Very naive brute force

To begin with, we can compute the answer for each length by just considering all subarrays with that length, doing exactly as the problem asks:

```cpp
for (int len = 1; len <= n; ++len) {
  int64_t ans = 0;
  for (int i = 0; i + len - 1 <= n - 1; ++i) {
    ans += *max_element(a.begin() + i, a.begin() + i + len);
  }
  cout << ans << ' ';
}
cout << '\n';
```

The time complexity of this solution is $\mathcal{O}(n^3)$.

## Slight improvement

There are $\mathcal{O}(n^2)$ subarrays, and we can represent each one with two numbers: $i$ and $j$ ($i \le j$), which will denote the subarray from $a[i]$ to $a[j]$. If we fix $i$ and iterate $j$ from $i$ to $n-1$, we can maintain the rolling maximum in $\mathcal{O}(1)$:

```cpp
vector<int64_t> s(n + 1);
for (int i = 0; i < n; ++i) {
  int mx = a[i];
  for (int j = i; j < n; ++j) {
    mx = max(mx, a[j]);
    s[j - i + 1] += mx;
  }
}
for (int i = 1; i <= n; ++i) {
  cout << s[i] << ' ';
}
cout << '\n';
```
The time complexity of this solution is $\mathcal{O}(n^2)$.

## Full solution

For now, let us imagine that our array consisted of only unique elements. In this case, each subarray will also have a unique maximum element. 

The issue we're facing right now is that the maximum element changes sporadically as the subarray we're in changes. If we fix the subarray we're looking at, we need to sum up the maximum elements. However, if we fix the maximum element, we need to sum up... the number of subarrays. And this is the key insight!

Let us fix an element $a[i]$ that we want to be the maximum. Then, let us find the first element bigger than $a[i]$ to the left and to the right (how? using a monotonic stack (recommended!), or binary search, or any other method you prefer. This [CSES problem](https://cses.fi/problemset/task/1645) should help). We can create subarrays between these boundaries freely.

In the example shown below, $a[i] = 10$:

$$[3,11,{\color{green}1,4,10,7,6,5},12,8,9,2]$$

Just as a recap to ensure that we're understanding what's going on, if we denote the position of $11$ as $l$ and the position of $12$ as $r$, how many **total** subarrays that include $10$ have $10$ as their maximum?

<details>
<summary>Answer</summary>

Starting at $i$, we can choose the left endpoint to be $i$, $i-1$, $i-2$, all the way down to $l+1$. The right endpoint, which is independent of the left endpoint can also be chosen to be $i$, $i+1$, $i+2$, all the way down to $r-1$. So the answer is $(i-(l+1)+1)((r-1)-i+1) = (i-l)(r-i)$. Here, this is equal to $12$.
</details>

However, we need to group subarrays by their length, rather than just counting how many there are in total. There is only one subarray with a single element: $a[i]$ itself. With two elements, we have two subarrays. The pattern is clear: with $k$ elements, we have $k$ subarrays, and this is true until we hit one of the boundaries.

<style>
.wm-array {
  text-align: center;
  margin: 24px 0;
  font-family: KaTeX_Main, "Times New Roman", serif;
  font-size: 1.2em;
}

.wm-inner {
  position: relative;
  display: inline-block;
  isolation: isolate;
}

.wm-box {
  position: absolute;
  background: rgba(96, 149, 223, 0.14);
  border: 1px solid #6095df;
  height: 1.4em;
  box-sizing: border-box;
  z-index: -1;
  pointer-events: none;
}
</style>

<div id="window-max-diagrams"></div>
<div style="text-align: center; font-size: 0.85em; opacity: 0.7;">
  Valid subarrays for lengths 1, 2, and 3, respectively.
</div>

<script>
const container = document.getElementById("window-max-diagrams");
const a = [3,11,1,4,10,7,6,5,12,8,9,2];
const i = 4;

for (let len = 1; len <= 3; ++len) {
  const row = document.createElement("div");
  row.className = "wm-array";
  row.innerHTML = `
    <span class="wm-inner">[${a.map((x, j) =>
      `<span class="wm-num">${x}</span>${j === 11 ? "" : ", "}`
    ).map((x, j) =>
      j >= 2 && j <= 7 ? `<span style="color: green;">${x}</span>` : x
    ).join("")}]</span>
  `;
  container.appendChild(row);

  const inner = row.querySelector(".wm-inner");
  const nums = inner.querySelectorAll(".wm-num");

  for (let j = 0; j < len; ++j) {
    const l = i - j;
    const r = l + len - 1;

    const box = document.createElement("div");
    box.className = "wm-box";

    box.style.left = `${nums[l].offsetLeft - 3}px`;
    box.style.width = `${
      nums[r].offsetLeft + nums[r].offsetWidth
      - nums[l].offsetLeft + 6
    }px`;
    box.style.top = `calc(50% - 0.7em + ${
      (j - (len - 1) / 2) * 6
    }px)`;

    inner.appendChild(box);
  }
}
</script>

Let $L=i-l$ and $R=r-i$. Then, for lengths $l$ from $1$ to $\min(L, R)$, we have $l$ subarrays.

You will then notice that for a length of $4$, there are $3$ subarrays. In this case, $L=3$ and $R=4$. It turns out that there are an additional $|L-R|$ lengths for which we have exactly $\min(L, R)$ subarrays. You can derive this easily using inequalities, but I think it's easier to notice this with an example, as we just did.

After this, for lengths $5=\max(L,R)+1$ to $6=L+R-1$, the number of subarrays is $2$ and $1$, respectively. Indeed, this decreases by $1$ as the length increases.

For the curious, this can be precisely derived (without any 'guesswork' involved) by doing the following, but I strongly recommend you try an example and extrapolate the pattern:

<details>
<summary>Derivation</summary>

Suppose we want to construct a subarray of length $k \in [1, L+R-1]$ containing $a[i]$, with $a[i]$ as its maximum element. Let $x$ and $y$ denote the number of elements we take to the left and to the right of $a[i]$, respectively.

We have the following constraints:

$$
\begin{gathered}
0 \le x \le L-1, \\
0 \le y \le R-1, \\
x+y+1 = k.
\end{gathered}
$$

Substituting $y=k-1-x$ into the second inequality, we get

$$k-R \le x \le k-1.$$

Combining this with the first inequality, we get

$$\max(0,k-R) \le x \le \min(L-1,k-1).$$

Since every choice of $x$ uniquely determines $y$, the number of valid subarrays is

$$\min(L-1,k-1)-\max(0,k-R)+1.$$

Simplifying this expression for the three cases gives us

$$
\begin{cases}
k & 1 \le k \le \min(L,R), \\
\min(L,R) & \min(L,R) < k \le \max(L,R), \\
L+R-k & \max(L,R) < k \le L+R-1.
\end{cases}
$$

</details>

The number of subarrays for each length can be summarized by this graph:

<div style="max-width: 600px; margin: 24px auto;">
  <svg viewBox="0 0 600 275" width="100%">
    <g stroke="currentColor" stroke-width="0.8"
       stroke-opacity="0.3" stroke-dasharray="3 4" fill="none">
      <path d="M90 208 H538 V240"/>
      <path d="M122 208 V240"/>
      <path d="M90 176 H154 V240"/>
      <path d="M90 144 H186 V240"/>
      <path d="M90 48 H282 V240"/>
      <path d="M378 48 V240"/>
    </g>
    <g stroke="currentColor" stroke-width="1.1" fill="none">
      <path d="M90 15 V240 H575"/>
      <path d="M86 22 L90 15 L94 22"/>
      <path d="M568 236 L575 240 L568 244"/>
      <path d="M122 236 v8 M154 236 v8 M186 236 v8
               M282 236 v8 M378 236 v8 M538 236 v8"/>
      <path d="M86 240 h8 M86 208 h8 M86 176 h8
               M86 144 h8 M86 48 h8"/>
    </g>
    <path d="M122 208 L282 48 H378 L538 208"
          fill="none" stroke="#6095df" stroke-width="2"/>
    <g fill="#6095df">
      <circle cx="122" cy="208" r="3.2"/>
      <circle cx="154" cy="176" r="3.2"/>
      <circle cx="186" cy="144" r="3.2"/>
      <circle cx="282" cy="48" r="3.2"/>
      <circle cx="378" cy="48" r="3.2"/>
      <circle cx="538" cy="208" r="3.2"/>
    </g>
    <g fill="currentColor" font-family="KaTeX_Main, serif"
       font-size="15" text-anchor="end">
      <text x="79" y="244">0</text>
      <text x="79" y="212">1</text>
      <text x="79" y="180">2</text>
      <text x="79" y="148">3</text>
      <text x="79" y="52">min(<tspan font-family="KaTeX_Math" font-style="italic">L</tspan>, <tspan font-family="KaTeX_Math" font-style="italic">R</tspan>)</text>
    </g>
    <g fill="currentColor" font-family="KaTeX_Main, serif"
       font-size="15" text-anchor="middle">
      <text x="122" y="260">1</text>
      <text x="154" y="260">2</text>
      <text x="186" y="260">3</text>
      <text x="282" y="260">min(<tspan font-family="KaTeX_Math" font-style="italic">L</tspan>, <tspan font-family="KaTeX_Math" font-style="italic">R</tspan>)</text>
      <text x="378" y="260">max(<tspan font-family="KaTeX_Math" font-style="italic">L</tspan>, <tspan font-family="KaTeX_Math" font-style="italic">R</tspan>)</text>
      <text x="538" y="260"><tspan font-family="KaTeX_Math" font-style="italic">L</tspan> + <tspan font-family="KaTeX_Math" font-style="italic">R</tspan> − 1</text>
    </g>
  </svg>
  <div style="text-align: center; font-size: 0.85em; opacity: 0.7;">
    Number of valid subarrays as a function of subarray length.
  </div>
</div>

Using this idea, we can write a brute-force solution. Here, $\text{left}[i]$ and $\text{right}[i]$ denote the indices of the nearest elements strictly greater than $a[i]$ to its left and right, respectively (or $-1$ and $n$ if no such elements exist).

```cpp
vector<int64_t> s(n + 1);
for (int i = 0; i < n; ++i) {
  int L = i - left[i];
  int R = right[i] - i;
  for (int len = 1; len <= min(L, R); ++len) {
    s[len] += int64_t(a[i]) * len;
  }
  for (int len = min(L, R) + 1; len <= max(L, R); ++len) {
    s[len] += int64_t(a[i]) * min(L, R);
  }
  for (int len = max(L, R) + 1; len <= L + R - 1; ++len) {
    s[len] += int64_t(a[i]) * (L + R - len);
  }
}
for (int i = 1; i <= n; ++i) {
  cout << s[i] << ' ';
}
cout << '\n';
```

We can simply split the last loop to obtain:

```cpp
for (int i = 0; i < n; ++i) {
  int L = i - left[i];
  int R = right[i] - i;
  for (int len = 1; len <= min(L, R); ++len) {
    s[len] += int64_t(a[i]) * len;
  }
  for (int len = min(L, R) + 1; len <= max(L, R); ++len) {
    s[len] += int64_t(a[i]) * min(L, R);
  }
  for (int len = max(L, R) + 1; len <= L + R - 1; ++len) {
    s[len] += int64_t(a[i]) * (L + R);
  }
  for (int len = max(L, R) + 1; len <= L + R - 1; ++len) {
    s[len] += int64_t(-a[i]) * len;
  }
}
```

The rest of this editorial will focus on optimising these four loops.

### Fix for an element occurring more than once

Before we get to that, let's actually discuss how we can deal with the fact that a single element can occur multiple times in our real input.

Fortunately, the idea does remain mostly the same. Right now, if we simply choose our boundaries to be the first element to our left and right greater than us, then a case like this could cause us trouble:

$$[3,1,4,10,6,7,10,8,1]$$

You will notice that the subarray consisting of the whole array is counted twice: once by the occurrence of $10$ at index $3$ and another time by the occurrence of $10$ at index $6$.

Since the maximum may no longer be unique (as is the case for the whole array), we must pick a **single** element as the representative for a given subarray. This choice is arbitrary, but I will use the convention of the representative being the leftmost occurrence of the maximum element.

Let us think about how this would affect our algorithm. We know that the whole array should be counted by the $10$ at index $3$. So, our right boundary will move past the duplicate $10$ that occurs further ahead. However, to avoid counting the whole array again, the second $10$ at index $6$ cannot move behind the first $10$. In fact, we must remain strictly ahead of it to prevent counting the subarray $[3,6]$ twice!

The fix becomes clear. The left boundary is the first element greater than **or equal to** us, and the right boundary is the first element strictly greater than us. 

---

Let us get back to optimising the loops. You may notice that the second and third loops just add a constant to a range, which we can do easily with a regular [difference array]({{< ref "techniques/static-range-queries/when-inverses-exist/difference-arrays.md" >}}). The first and last loops require us to support the following operation: given $l, r, x$, add $ix$ to $s[i]$ for $i \in [l, r]$.

This should remind you of the following [CSES problem](https://cses.fi/problemset/task/1736). If you know how to solve this, you're pretty much done! However, it turns out that there's a simpler solution.

Since all updates are static, we have a few tricks up our sleeve. We'll make a new array $t$ and, for every operation we need to perform, we'll instead just add $x$ to $t[i]$ for $i \in [l, r]$. Finally, after all operations, we'll add $i\cdot t[i]$ to $s[i]$. We can perform these simpler operations with a difference array on $t$!

## Implementation

```cpp
#include <bits/stdc++.h>

using namespace std;

int main() {
  int n;
  cin >> n;
  vector<int> a(n);
  for (int &i : a) {
    cin >> i;
  }

  // to the left, find first element >= us
  // to the right, find first element > us
  vector<int> left(n), right(n);
  vector<int> stk = {-1};
  for (int i = 0; i < n; ++i) {
    while (stk.back() != -1 && a[stk.back()] < a[i]) {
      stk.pop_back();
    }
    left[i] = stk.back();
    stk.push_back(i);
  }
  stk = {n};
  for (int i = n - 1; i >= 0; --i) {
    while (stk.back() != n && a[stk.back()] <= a[i]) {
      stk.pop_back();
    }
    right[i] = stk.back();
    stk.push_back(i);
  }

  vector<int64_t> s(n + 2), t(n + 2);
  vector<int64_t> ds(n + 2), dt(n + 2);
  auto add_s = [&](int l, int r, int64_t x) { // add x to s[l...r]
    if (l <= r) {
      ds[l] += x, ds[r + 1] -= x;
    }
  };
  auto add_t = [&](int l, int r, int64_t x) { // add x to t[l...r]
    if (l <= r) {
      dt[l] += x, dt[r + 1] -= x;
    }
  };

  for (int i = 0; i < n; ++i) {
    int L = i - left[i];
    int R = right[i] - i;
    add_s(min(L, R) + 1, max(L, R), int64_t(a[i]) * min(L, R));
    add_s(max(L, R) + 1, L + R - 1, int64_t(a[i]) * (L + R));
    add_t(1, min(L, R), a[i]);
    add_t(max(L, R) + 1, L + R - 1, -a[i]);
  }

  partial_sum(dt.begin(), dt.end(), t.begin());
  partial_sum(ds.begin(), ds.end(), s.begin());
  for (int i = 1; i <= n; ++i) {
    s[i] += int64_t(i) * t[i];
  }

  for (int i = 1; i <= n; ++i) {
    cout << s[i] << ' ';
  }
  cout << '\n';
}
```

The time complexity of this solution is $\mathcal{O}(n)$.

## Bonus (very short solution!)

*Thanks to sremiora for telling me about this solution!*

Let us observe what happens when we take the prefix sum of an array twice:

$$
[1,0,0,0,0] \to [1,1,1,1,1] \to [1,2,3,4,5]
$$

What if we instead started with the following array?

$$
[1,0,-1,0,0] \to [1,1,0,0,0] \to [1,2,2,2,2]
$$

Notice how taking the prefix sum once gives us an array that describes how much the resulting array will increase at each index when we take the prefix sum again. We can think of this intermediate array as an array of slopes.

Thus, the original array describes how these slopes change. In our second example, the slope initially increases by $1$ at index $1$, and then decreases by $1$ at index $3$. Consequently, the resulting array increases linearly until index $2$, after which it remains constant.

This gives us a very powerful way of constructing piecewise linear functions: instead of describing the function itself, we can simply describe where and by how much its slope changes.

Recall the trapezoid figure from before. The slope changes from $0$ to $1$ at $x=0$, from $1$ to $0$ at $x=\min(L,R)$, from $0$ to $-1$ at $x=\max(L,R)$, and back to $0$ from $-1$ at $x=L+R$. Using this observation, we can replace all of our earlier range updates with just four point updates.

Better yet, we can compute both the left and right boundaries in a single monotonic stack traversal with a nice trick, and if we do this, we obtain extremely concise code:

```cpp
#include <bits/stdc++.h>

using namespace std;

int main() {
  int t;
  cin >> t;
  while (t--) {
    int n;
    cin >> n;
    vector<int64_t> a(n), d(n + 3);
    for (int64_t &i : a) {
      cin >> i;
    }

    vector<int> stk = {-1};
    for (int i = 0; i <= n; ++i) {
      while (stk.back() != -1 && (i == n || a[stk.back()] < a[i])) {
        int j = stk.back();
        stk.pop_back();
        d[1] += a[j];
        d[j - stk.back() + 1] -= a[j];
        d[i - j + 1] -= a[j];
        d[i - stk.back() + 1] += a[j];
      }
      stk.push_back(i);
    }

    partial_sum(d.begin(), d.end(), d.begin());
    partial_sum(d.begin(), d.end(), d.begin());
    for (int i = 1; i <= n; ++i) {
      cout << d[i] << ' ';
    }
    cout << '\n';
  }
}
```

The time complexity of this solution is also $\mathcal{O}(n)$!