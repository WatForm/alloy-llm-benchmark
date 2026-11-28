sig N {}

sig suivant extends rel[N, N] {}

fact acyclic_over_N {
    all n: N | n !: suivant**n
}

fact acyclic {
    all n: N | n !: suivant**n
}

fact no_one_step_and_more {
    all n: N | n.suivant & n.suivant.suivant** = none
}