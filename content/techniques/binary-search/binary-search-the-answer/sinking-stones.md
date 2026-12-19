---
date: '2026-05-25T21:48:47Z'
draft: false
title: 'ZCO: Sinking Stones'
aliases:
  - /editorials/zco/sinking-stones/
editorial:
  platform: "ZCO"
  name: "Sinking Stones"
weight: 4
---

{{< problem "zco-sinking-stones" >}}


## Abridged problem statement

> You are given two arrays $x$ and $s$ of length $n$ ($1 \le x[i],s[i] \le 10^9$), with $x[i] < x[i + 1]$. Find the smallest $D$ such that you can get from $i=0$ to $i=n-1$ if you are allowed to jump from $i$ to $j$ when $|x[i]-x[j]| \le D$ and the number of jumps you've performed so far, including this jump, is strictly less than $s[j]$.

Let us fix $D$, that is, the distance we're allowed to jump. Then, if we can successfully reach $i=n-1$ with $D$, we can definitely reach it with $D+1$ too (with the same jumps). Thus, we can use binary search to find $D$!

## An important observation

For a fixed $D$, we will still need to make one observation: it is **never optimal** to jump left. **Proof**: consider a valid sequence of $k$ jumps $[i_0, i_1, \dots, i_k]$ (with $i_0 = 0$, $i_k = n-1$) that has a left jump. Suppose the very first left jump occurs at some $x$, so $i_{x-1}<i_x$ and $i_x>i_{x+1}$.

If $i_{x-1} < i_{x+1} < i_x$, the following sequence is also valid: $[i_0, i_1, \dots, i_{x-1}, i_{x+1}, i_{x+2}, \dots, i_k]$:

<div style="max-width: 600px; margin: 24px auto;">
  <svg viewBox="0 0 600 180" width="100%">
    <defs>
      <marker id="r1" viewBox="0 0 10 10"
              refX="9" refY="5" markerWidth="5"
              markerHeight="3.5" orient="auto">
        <path d="M0 0 L10 5 L0 10Z" fill="#e05252"/>
      </marker>
      <marker id="g1" viewBox="0 0 10 10"
              refX="9" refY="5" markerWidth="5"
              markerHeight="3.5" orient="auto">
        <path d="M0 0 L10 5 L0 10Z" fill="#29a36a"/>
      </marker>
    </defs>
    <g fill="none" stroke="currentColor" stroke-width="1.2">
      <path d="M60 90 H540 V138 H60Z"/>
      <path d="M108 90 V138 M156 90 V138
               M204 90 V138 M252 90 V138
               M300 90 V138 M348 90 V138
               M396 90 V138 M444 90 V138
               M492 90 V138"/>
    </g>
    <g fill="none" stroke="#e05252" stroke-width="1.8"
       marker-end="url(#r1)">
      <path d="M132 89 C132 4 468 4 468 89"/>
      <path d="M468 89 C468 42 324 42 324 89"/>
    </g>
    <path d="M132 139 C132 178 324 178 324 139"
          fill="none" stroke="#29a36a" stroke-width="1.8"
          marker-end="url(#g1)"/>
    <g fill="currentColor" font-family="KaTeX_Main, serif"
       font-size="19" text-anchor="middle">
      <text x="132" y="120"><tspan font-family="KaTeX_Math" font-style="italic">i</tspan><tspan baseline-shift="sub" font-size="12"><tspan font-family="KaTeX_Math" font-style="italic">x</tspan>−1</tspan></text>
      <text x="324" y="120"><tspan font-family="KaTeX_Math" font-style="italic">i</tspan><tspan baseline-shift="sub" font-size="12"><tspan font-family="KaTeX_Math" font-style="italic">x</tspan>+1</tspan></text>
      <text x="468" y="120"><tspan font-family="KaTeX_Math" font-style="italic">i</tspan><tspan baseline-shift="sub" font-size="12" font-family="KaTeX_Math" font-style="italic">x</tspan></text>
    </g>
  </svg>
</div>

And if $i_{x+1}<i_{x-1}<i_x$, then the following sequence is also valid: $[i_0, i_1, \dots, i_{x-2}, i_{x+1}, i_{x+2}, \dots, i_k]$:

<div style="max-width: 600px; margin: 24px auto;">
  <svg viewBox="0 0 600 180" width="100%">
    <defs>
      <marker id="r2" viewBox="0 0 10 10"
              refX="9" refY="5" markerWidth="5"
              markerHeight="3.5" orient="auto">
        <path d="M0 0 L10 5 L0 10Z" fill="#e05252"/>
      </marker>
      <marker id="g2" viewBox="0 0 10 10"
              refX="9" refY="5" markerWidth="5"
              markerHeight="3.5" orient="auto">
        <path d="M0 0 L10 5 L0 10Z" fill="#29a36a"/>
      </marker>
    </defs>
    <g fill="none" stroke="currentColor" stroke-width="1.2">
      <path d="M60 90 H540 V138 H60Z"/>
      <path d="M108 90 V138 M156 90 V138
               M204 90 V138 M252 90 V138
               M300 90 V138 M348 90 V138
               M396 90 V138 M444 90 V138
               M492 90 V138"/>
    </g>
    <g fill="none" stroke="#e05252" stroke-width="1.8"
       marker-end="url(#r2)">
      <path d="M84 89 C84 10 372 10 372 89"/>
      <path d="M372 89 C372 46 516 46 516 89"/>
      <path d="M516 89 C516 -4 228 -4 228 89"/>
    </g>
    <path d="M84 139 C84 178 228 178 228 139"
          fill="none" stroke="#29a36a" stroke-width="1.8"
          marker-end="url(#g2)"/>
    <g fill="currentColor" font-family="KaTeX_Main, serif"
       font-size="19" text-anchor="middle">
      <text x="84" y="120"><tspan font-family="KaTeX_Math" font-style="italic">i</tspan><tspan baseline-shift="sub" font-size="12"><tspan font-family="KaTeX_Math" font-style="italic">x</tspan>−2</tspan></text>
      <text x="228" y="120"><tspan font-family="KaTeX_Math" font-style="italic">i</tspan><tspan baseline-shift="sub" font-size="12"><tspan font-family="KaTeX_Math" font-style="italic">x</tspan>+1</tspan></text>
      <text x="372" y="120"><tspan font-family="KaTeX_Math" font-style="italic">i</tspan><tspan baseline-shift="sub" font-size="12"><tspan font-family="KaTeX_Math" font-style="italic">x</tspan>−1</tspan></text>
      <text x="516" y="120"><tspan font-family="KaTeX_Math" font-style="italic">i</tspan><tspan baseline-shift="sub" font-size="12" font-family="KaTeX_Math" font-style="italic">x</tspan></text>
    </g>
  </svg>
</div>

None of the $\text{\#jumps} < s[i_t]$ conditions are violated since we only decrease the number of jumps we make in each case. Also, our replacement jumps are no further than the original ones.

One more thing: once we're at a given index, its $s$ value doesn't matter apart from having been big enough to allow us to jump there in the first place. Therefore, if we're currently at $i$, it is optimal to jump to the furthest $j$ such that $\text{\#jumps} < s[j]$ and $x[j]-x[i] \le D$. We can combine these observations to obtain our solution:

<details>
<summary>Code</summary>

```cpp
#include <bits/stdc++.h>

using namespace std;

int main() {
  int n;
  cin >> n;
  vector<int> x(n), s(n);
  for (int &i : x) {
    cin >> i;
  }
  for (int i = 1; i < n; ++i) {
    cin >> s[i];
  }
  s[0] = s[n - 1] = numeric_limits<int>::max();

  auto check = [&](int d) {
    int i = 0, ptr = 1;
    for (int t = 1; i < n - 1; ++t) {
      int j = n;
      while (ptr < n && x[ptr] - x[i] <= d) {
        if (t < s[ptr]) {
          j = ptr;
        }
        ptr++;
      }
      i = j;
    }
    return i == n;
  };

  cout << *ranges::partition_point(views::iota(0, x[n - 1] - x[0]), check) << '\n';
}
```

Note that `ranges::partition_point` finds the first `false` value, given a predicate. To learn more, see [this](https://codeforces.com/blog/entry/134777)! 

The time complexity of this solution is $\mathcal{O}(n \log{X})$, where $X=x[n-1]-x[0]$.

</details>
