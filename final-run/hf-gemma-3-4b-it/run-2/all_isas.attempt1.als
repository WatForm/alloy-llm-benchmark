```alloy
sig E {
    isa : set(C)
    all_isas_attr : set(C)
}

sig C {
    genls : set(C)
}

fact disjoint {
    E.isa.disjoint(E.isa)
    C.genls.disjoint(C.genls)
}

fact inverse_dag {
    C.genls => edge {
        out: C
        in: C
    }
    C.genls => edge {
        out: C
        in: C
    }
}

fact dag_constraints {
    all C, C' : C {
        C.genls.size <= 1
    }
}

fact isas_constraints {
    all E, C : E {
        E.isa.size <= 1
    }
}

fact all_isas_attr_constraints {
    all E, C : E {
        E.all_isas_attr.size <= 1
    }
}

fact all_isas_attr_relationship {
    all E, C : E {
        C in E.all_isas_attr
        implies C in E.isa
    }
}

fact reachable_c_set {
    all E, C : E {
        let reachable_cs = C in C.genls*.C
        E.all_isas_attr = reachable_cs
    }
}
```