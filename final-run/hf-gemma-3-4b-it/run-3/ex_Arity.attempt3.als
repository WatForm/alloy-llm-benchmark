```alloy
sig A {}
sig B {}
sig C {}

func r : A -> C {
    all x : A, y : C | r(x) = y
}

assert A.size = 3
assert B.size = 3
assert C.size = 3
```