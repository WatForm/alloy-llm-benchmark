```alloy
sig N {
    suivant : N
}

var
    n : N
0..*;
assert !suivant(n, n);
assert !suivant(n, n);
```