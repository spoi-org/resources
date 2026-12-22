---
draft: false
title: "Sliding Window"
weight: 11
---

The sliding window technique maintains a "window" of elements as you iterate through an array. It's particularly useful for finding subarrays that satisfy certain conditions.

## Types of Sliding Windows

1. **Fixed-size window**: Window size is constant (e.g., Sliding Median)
2. **Variable-size window**: Window expands/shrinks based on conditions (e.g., Playlist)

<figure>
  <img
    src="/concepts/sliding-window.svg"
    alt="Array with a window over the elements 1, 5 and 1, which sum to 7"
    style="display:block; width:100%; max-width:380px; height:auto; margin:0 auto;"
  >
</figure>

The sliding window technique is used in problems like Playlist, Subarray Sums I, and Distinct Values Subarrays. See [Deque](/concepts/deque/) for how deques can optimize sliding window problems.
