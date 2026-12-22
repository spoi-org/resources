---
draft: false
title: "Negative Numbers"
weight: 13
---

In a computer, all numbers are stored in binary. (This representation is called **two's complement** and is used by virtually all modern computers. Understanding it is essential for bit manipulation (see [Bit Operations](/concepts/bit-operations/)).) For an `int`, the computer allocates 32 bits. The number 5 stored in an `int` actually looks like:

$$
00000000000000000000000000000101
$$

Now for an `unsigned int`, the largest number you can store would be $2^{32} - 1 = 4{,}294{,}967{,}295$, which in binary would be:

$$
11111111111111111111111111111111
$$

However, a regular `int` needs the capability to store negative numbers. If we start from 0 and then subtract 1, we roll back and reach -1, which would be:

$$
11111111111111111111111111111111
$$

Going back one more place gives -2:

$$
11111111111111111111111111111110
$$

And so on, until $-2^{31} = -2{,}147{,}483{,}648$:

$$
10000000000000000000000000000000
$$

If you subtract one from this, you go to $2^{31} - 1 = 2{,}147{,}483{,}647$:

$$
01111111111111111111111111111111
$$

The way to convert from binary to decimal using this signed format is to realize that the leftmost bit represents $-2^{31}$ instead of positive $2^{31}$. So to write a negative number in binary, you can set the leftmost bit to 1 and then find what number to add to $-2^{31}$ to get $-n$. This would be $2^{31} - n$. Finding this is a pain, however, so there's a much better way:

Say we want to find out what -9 is in binary. First, we must take the **1's complement** of positive 9. This simply means we flip every bit (0's become 1's and 1's become 0's):

$$
\begin{aligned}
9 &= 00000000000000000000000000001001 \\
  &\phantom{=}\; 11111111111111111111111111110110 = -10
\end{aligned}
$$

If your positive number was $n$, this will give you $-n-1$. To get $-n$, you must add 1. This is called taking the **2's complement**. This would give you:

$$
-9 = 11111111111111111111111111110111
$$
