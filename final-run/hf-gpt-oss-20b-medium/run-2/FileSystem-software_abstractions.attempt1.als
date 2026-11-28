sig Object {}
sig Directory in Object {}
sig File in Object {}
sig Alias in File {}
one sig Root in Directory {}

contents: Directory -> set Object
to: Alias -> one Object

fact SubsetCover {
    all o:Object | o in Directory or o in File
}

fact DisjointSubsets {
    no d: Directory & File
}

fact RootNotContainer {
    all d: Directory | Root not in d.contents
}

fact RootReachability {
    all o:Object | o != Root implies o in Root.+contents
}

fact ContentsAcyclic {
    all d: Directory | d not in d.contents^+
}

fact MaxOneContainer {
    all o:Object | lone d: Directory | o in d.contents
}

fact ToAcyclic {
    all a: Alias | a not in a.to^+
}