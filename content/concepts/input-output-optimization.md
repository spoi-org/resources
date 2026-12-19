---
draft: false
title: "Input Output Optimization"
weight: 2
---

## `ios_base::sync_with_stdio(false)`
By default, C++ streams (cin, cout) are synchronized with C's stdio (scanf, printf) to allow interleaved use. This synchronization adds overhead. Calling `ios_base::sync_with_stdio(false)` disables this synchronization, making C++ streams significantly faster—often 2-3x faster for large inputs. However, once disabled, you cannot mix C++ streams with C-style I/O in the same program. This is particularly useful in competitive programming where performance matters and you only use cin/cout.

`std::cin` is also tied to `std::cout`, which means that whenever input is accpeted, the output is first flushed(displayed) before acccepting input, which is useful for interactive programs but not needed for competitive programming. We usually untie these with `cin.tie(nullptr)`.


```cpp
ios_base::sync_with_stdio(false);
cin.tie(nullptr);
```


## `endl` vs `"\n"`

The `endl` manipulator does two things: inserts a newline character and flushes the output buffer. Flushing is an expensive operation that forces immediate write to the output device. In contrast, `"\n"` only inserts a newline without flushing. For programs with many output lines, using `"\n"` instead of `endl` can dramatically improve performance since the buffer is flushed automatically when full or when the program ends. Use `endl` only when you need immediate output (like interactive programs) or while debugger for when you need to know exactly when the code breaks; otherwise, use `"\n"`.


```cpp
// Slow
cout << "Result: " << x << endl;
// Fast
cout << "Result: " << x << "\n";
```

