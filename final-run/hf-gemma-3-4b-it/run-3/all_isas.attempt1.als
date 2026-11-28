```alloy
sig E {
    isa : set(C)
    all_isas_attr : set(C)
}

sig C {
    genls : set(C)
}

fact disjoint {
    E.isa & C.genls \ disjoint
}

fact acyclic_graph {
    C.genls \ acyclic
}

fact at_most_one_parent {
    forall c : C
        count (C.genls where key == c) <= 1
}

fact at_most_one_root {
    count (C where !exists c1 : C where c1.genls includes key) <= 1
}

fact all_isas_attr_equivalence {
    forall e : E
        E.all_isas_attr[e] = C where key in (reachable(E.isa[e], C.genls))
}

fact no_cycles_in_isas {
    forall e : E
        e.isa \ bag_of (reachable(e.isa, C.genls))
}
```