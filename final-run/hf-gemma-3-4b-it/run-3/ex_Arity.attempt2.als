sig A {}
sig B {}
sig C {}

func r : A -> C {
    all x : A, y : C | x.r = y
}

assert A.size <= 3
assert B.size <= 3
assert C.size <= 3