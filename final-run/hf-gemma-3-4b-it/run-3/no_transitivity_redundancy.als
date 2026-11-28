```alloy
sig N {
    suivant : N* -> N
    key suivant
}

property acyclic {
    suivant E1 E2 => E1 != E2
}

property no_cycles {
    forall n: N,
    let reachable := reachable suivant n
    in
    length reachable = length (distinct reachable)
}
```