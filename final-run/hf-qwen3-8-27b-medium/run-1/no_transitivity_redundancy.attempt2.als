sig N {}
sig suivant {}

fact { suivant subset N -> N }

fact acyclic_over_N {
    all n: N | n !: n.suivant**
}

fact acyclic {
    all n: N | n !: n.suivant**
}

fact no_one_step_and_more {
    all n: N | n.suivant & n.suivant.suivant** = none
}