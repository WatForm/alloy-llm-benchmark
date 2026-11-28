```alloy
sig E {
    isa : set(C)
    all_isas_attr : set(C)
}

sig C {
    genls : set(C)
}

fact disjoint {
    E.isa && C.genls
}

fact inverse_dag {
    C => rel genls : C
    genls != C
    !genls.genls.genls
    !genls.genls
    !genls
}

fact isas_to_genls {
    E.isa => rel isas : C
    C => rel genls : C
    E.isa.genls == C.genls
}

fact all_isas_attr_equals_reachable {
    E.all_isas_attr => rel all_isas_attr : C
    C => rel genls : C
    E.isa => rel isas : C
    all_isas_attr == set(C) such that C in all_isas_attr => C in isas
}

fact no_cycles {
    E.isa => rel isas : C
    C => rel genls : C
    forall e : E {
        if isas(e) != [] then
            let c1, c2 := isas(e)
            if c1 != [] then
                let reachable_c := set(C) such that c in reachable_c => c in c1.genls
                if c2 != [] then
                    forall c : c2 {
                        if c in reachable_c then
                            false
                        else true
                    }
            else
                true
        else
            true
    }
}
```