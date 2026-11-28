```alloy
sig N {
    suivant : N* -> N
    key suivant
}

property acyclic {
    suivant E1 E2 => E1 != E2
}
```