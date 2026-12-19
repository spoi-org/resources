---
draft: false
title: "Two Pointers"
weight: 10
---

The two-pointer technique is a powerful approach for solving problems on sorted arrays or sequences. Instead of using nested loops (which give $O(n^2)$), we maintain two pointers that move through the array based on certain conditions, achieving $O(n)$ time complexity.

## When to Use Two Pointers

Use the two-pointer technique when:
- *Finding pairs with a target sum*: One pointer at start, one at end
- *Merging two sorted arrays*: One pointer in each array
- *Removing duplicates*: One pointer for reading, one for writing
- *Sliding window problems*: Left and right boundaries of a window

## Example: Sum of Two Values

Given a sorted array, find two numbers that sum to a target value.

[

]

The algorithm works as follows:
1. Start with `left = 0` and `right = n-1`
2. If `arr[left] + arr[right] == target`, we found the pair
3. If the sum is too small, move `left` right (to get a larger value)
4. If the sum is too large, move `right` left (to get a smaller value)


```cpp
int left = 0, right = n - 1;
while (left < right) {
    int sum = arr[left] + arr[right];
    if (sum == target) {
        cout << left << " " << right << endl;
        return;
    } else if (sum < target) {
        left++;  // Need a larger sum
    } else {
        right--; // Need a smaller sum
    }
}
```


This technique is used in Sum of Two Values, Sum of Three Values, and Sum of Four Values problems. See also @sliding-window for the related sliding window technique.
