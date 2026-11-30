---
draft: false
title: "Backtracking"
weight: 12
---

"....",
  "....",
  "....",
  "....",
))

  "Q...",
  "....",
  "....",
  "....",
))

  ".Q..",
  "....",
  "....",
  "....",
))

  "..Q.",
  "....",
  "....",
  "....",
))

  "...Q",
  "....",
  "....",
  "....",
))

  ".Q..",
  "Q...",
  "....",
  "....",
))

  ".Q..",
  ".Q..",
  "....",
  "....",
))

  ".Q..",
  "..Q.",
  "....",
  "....",
))

  ".Q..",
  "...Q",
  "....",
  "....",
))

  ".Q..",
  "...Q",
  "Q...",
  "....",
))

  ".Q..",
  "...Q",
  ".Q..",
  "....",
))

  ".Q..",
  "...Q",
  "..Q.",
  "....",
))

  ".Q..",
  "...Q",
  "...Q",
  "....",
))

  // This function should be used only inside math blocks for its intended effect.
  "{"
  let i = 0
  while i < arr.len() {
    str(arr.at(i))
    if i != arr.len() - 1 {
      ", "
    }
    i = i + 1
  }
  "}"
}

  cetz.canvas({
    import cetz.draw: *

    let i = 0
    while i < arr.len() {
      content((0.35 + 0.7 * (i - 1), 0.3), [#i])
      rect((0.7 * (i - 1), 0), (0.7 * i, -0.7), name: "box")
      content((name: "box", anchor: "center"), box(fill: white, text[#arr.at(i)]))
      i = i + 1
    }
  })
}

  if num.signum() == -1 {
    "("
    str(num)
    ")"
  } else {
    str(num)
  }
}

  table(
    columns: 4,
    [0], [1], [2], [3],
    [1], [2], [3], [4],
    [2], [3], [4], [5],
    [3], [4], [5], [6],
  ),
  caption: [First diagonal],
  supplement: none,
)

  table(
    columns: 4,
    [3], [2], [1], [0],
    [4], [3], [2], [1],
    [5], [4], [3], [2],
    [6], [5], [4], [3],
  ),
  caption: [Second diagonal],
  supplement: none,
)

A backtracking algorithm is one where you recursively go through all possibilities and then backtrack at invalid solutions. Let's use an example to explain this better.

Say we want to know, for an $n \times n$ chess board, how many ways are there to place $n$ queens such that no two queens attack each other. (If you don't know anything about chess, two queens attack each other if they both lie on the same row, column, or diagonal.)

This problem can be solved by using backtracking. We can start by placing the first queen in all positions on the first row. For each of those positions, we see which positions we can place a queen in the second row, and so on. Let's look at some partial solutions when $n = 4$.

[

]

As you can see, we start with an empty board, then we place a queen in all positions on the first row. Then we place the next queen on the next row in a valid position and go from there. We only go further if the existing position is valid and prune off any invalid position, saving a lot of time as invalid positions don't branch off to take more invalid positions. This is the essence of backtracking.

To write the code for this, we need four arrays: one for the row, one for the columns, and one for each of the two diagonals. If `row[i]` is true, that means there's a queen in that row and we can't place another queen there. The indexes of the two diagonals will be as follows:

[

]

If a queen is on row `i` and column `j`, then it will be on `row[i]`, `column[j]`, `diag1[i + j]`, and `diag2[(n-1) - j + i]`. Then for the next row, a queen can't be placed on this row, column, or diagonal.

Here's the code implementation for this algorithm:


```cpp
#include <bits/stdc++.h>
using namespace std;

int n, ans = 0;
vector<bool> col, diag1, diag2;

void findPositions(int i = 0) {
  if (i == n) { // If true, we successfully placed all the queens in an arrangement.
    ans++;
    return;
  }

  for (int j = 0; j < n; j++) {
    if (col[j] || diag1[i+j] || diag2[(n-1)-j+i]) // The new queen would be attacked
      continue;
    col[j] = diag1[i+j] = diag2[(n-1)-j+i] = true; // Placing the queen on the current spot
    findPositions(i+1);
    col[j] = diag1[i+j] = diag2[(n-1)-j+i] = false; // Removing queen from the current spot
  }
}

int main() {
  ios_base::sync_with_stdio(0);
  cin.tie(0);
  cout.tie(0);

  cin >> n;
  col.resize(n);
  diag1.resize(2*n-1);
  diag2.resize(2*n-1);
  findPositions();

  cout << ans << endl;
  return 0;
}
```


The `resize()` function of a vector is used when you wish to specify the size of a `vector` after its initialization. The `findPositions()` function has a default value of `i = 0`, so if the parameter isn't supplied, it assumes the value to be `0`.

Also observe that we didn't use a `row` vector because the backtracking algorithm ensures that we are placing a new queen on a new row each time.

The complexity of this code is $O(n!)$, which grows very quickly. Solving the problem for high values of $n$ takes a very long time. The highest anybody has computed is $q(27) = 234907967154122528$, and this took over a year of computing! ([See here](https://github.com/preusser/q27)).
