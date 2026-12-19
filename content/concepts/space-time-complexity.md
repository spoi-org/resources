---
draft: false
title: "Space & Time Complexity"
weight: 3
---

Space complexity is simply a measure of how much memory a program requires and time complexity is simply a measure of how much longer it takes a program to run as the input size grows larger. We represent it by using something called Big-O Notation. For instance, say we have a program that has a time complexity of $O(n)$; this means that the function is linear, i.e., if you double the input size, the program will take twice as long. A program with time complexity $O(n^2)$ will take 4 times as long for twice the input size.

Similarly, a program with a space complexity of $O(n)$ will take twice the memory for double the input size. E.g a program that uses an array to store the $n$ values in the input. A program with a space complexity of $O(n^2)$ will take 4 times as much memory for double the input.

When solving a problem, always analyze the time complexity of your algorithm. To verify your solution will run efficiently, substitute the maximum input size into your time complexity formula. The resulting number of operations should be less than $10^8$, as this is approximately how many operations a typical computer can execute per second. Also check your space complexity and memory limits. While the constrains on space complexity are more lenient, some problems will require you to think about how to optimize memory.

The time complexity for the CSES Questions which will you see throughout the book have a time limit of 1.00s and a memory limit of 512MB.
