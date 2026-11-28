signature N

relation suivant: N* -> N

key suivant

property acyclic {
    suivant E1 E2 => E1 != E2
}

property no_cycles {
    forall n: N,
    let reachables := reachable suivant n
    in
    length reachables = length (distinct reachables)
}