```alloy
signature A, B, C

relation r : A -> C

all (a : A) (c : C) : r(a) in C
```