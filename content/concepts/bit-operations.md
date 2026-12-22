---
draft: false
title: "Bit Operations"
weight: 14
---

In C++, you can perform binary operations on individual bits. This may sound confusing, so let's look at some examples.

## AND (`&`)

Let's say I have the numbers 5 and 6. The question is: what would be the output of `cout << (5 & 6);`?

First we write 5 and 6 in binary, which become 0101 and 0110. Then we perform the `and` operation on each bit to get a new number in binary:

$$
\begin{array}{rr}
 & 0101 \\
 \texttt{\&} & 0110 \\
\hline
 & 0100
\end{array}
$$

Finally, convert 0100 back to decimal, which is 4.

So the code `cout << (5 & 6);` would output `4`.

## OR (`|`)

Now we want to find out the output of `cout << (5 | 6);`. We now perform the `or` operation on each bit:

$$
\begin{array}{rr}
 & 0101 \\
 \texttt{|} & 0110 \\
\hline
 & 0111
\end{array}
$$

Which is 7 in decimal.

## XOR (`^`)

Now we want to find out the output of `cout << (5 ^ 6);`. We now perform the `xor` operation on each bit:

$$
\begin{array}{rr}
 & 0101 \\
 \texttt{\textasciicircum} & 0110 \\
\hline
 & 0011
\end{array}
$$

Which is 3 in decimal.

## NOT (`~`)

The `not (~)` operator flips all the bits of a number. In the earlier examples, we were only showing 4 bits because the numbers were small. However, the `int` type has a total of 32 bits. So if you want to find the output of `cout << (~5);`, the answer would be:

$$
\begin{array}{rr}
 \texttt{\textasciitilde} & 00000000000000000000000000000101 \\
\hline
 & 11111111111111111111111111111010
\end{array}
$$

Which is `-6`. This is because `~` generates the 1's complement which for some positive $n$ will give you $-n-1$.

## Left Shift (`<<`) and Right Shift (`>>`)

Left shifting is moving all the bits some number of places to the left. Each left shift is just multiplying the number by 2. So `cout << (3 << 4);` would be $000011 \to 000110 \to 001100 \to 011000 \to 110000$, which is $3 \times 2^4 = 3 \times 16 = 48$. Right shifting works in the exact opposite manner. Each right shift gives you the floor of the number divided by 2 ($\lfloor n/2 \rfloor$). So `cout << (57 >> 3);` is $111001 \to 011100 \to 001110 \to 000111 = 7$.

## Lowest Set Bit (LSB)

The lowest set bit is the value of the rightmost bit of a binary number that is set to 1. This bit contributes the least to the number. For example, the number 20 in binary is 10100. The rightmost bit that is 1 is in the third position from the right (0-indexed from the right). The value it represents is $100_2 = 2^2 = 4$, which means $\text{LSB}(20) = 4$.

If you want to find the $\text{LSB}(n)$, all you have to do is `n & -n`.

Why does this work? For that, you must first break up `-n` into `~n + 1` because that's taking the 2's complement. When you take the 1's complement of $n$ (`~n`), the rightmost 1 becomes the rightmost 0. All bits to the right of this 0 are 1's.

If you now add 1 to get the 2's complement, all the ones up to the rightmost 0 become 0's and the rightmost 0 becomes a 1. So now when you take the `and` of `n` and `-n`, the bits just before the rightmost one have all been flipped, so `&` will make them all 0's. Only the rightmost bit is 1 in both `n` and `-n`, so it will be preserved. This will give you a new number in binary which is the $\text{LSB}(n)$.

Here's how it looks on 20:

$$
\begin{array}{rr}
 20 = & 00000000000000000000000000010{\color{red}1}00 \\
 \texttt{\&}\ {-20} = & 11111111111111111111111111101{\color{red}1}00 \\
\hline
 & 00000000000000000000000000000{\color{red}1}00
\end{array}
$$
