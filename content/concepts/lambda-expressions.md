---
draft: false
title: "Lambda Expressions"
weight: 6
---

Lambda expressions are a way to write functions inline without having to write them separately. For example:


```cpp
#include <bits/stdc++.h>
using namespace std;

int main(){
  int n;
  cin >> n;

  function<int (int)> fact = [&] (int num){ // defining the lambda expression
    if(num == 1)
      return 1;
    return num * fact(num-1);
  };

  cout << fact(n) << endl;
  return 0;
}
```


As you can see, we've defined a function within the main function. The first part, `function<int (int)>`, says that you're making a function with return type `int` and one `int` parameter. Then, after the equal sign, the `[&]` part allows you to access variables in the scope of the outer function by reference. `[=]` would allow you to access them by value, and `[]` wouldn't allow any access. Then you write the actual contents of the function inside the braces.

Lambda expressions are also useful to just make temporary functions without having to make it into a variable. You'll see this used properly in the next section.
