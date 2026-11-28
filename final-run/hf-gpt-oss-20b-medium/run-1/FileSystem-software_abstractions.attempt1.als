sig Object {}

sig Directory extends Object {
    contents: set Object
}

sig File extends Object {}

sig Alias extends File {
    to: one Object
}

one sig Root extends Directory {}

fact partition {
    all o: Object | o in Directory or o in File
}

fact rootNotContained {
    all d: Directory | Root not in d.contents
}

fact rootReachAll {
    all o: Object | o != Root implies o in Root.^contents
}

fact contentsAcyclic {
    no d: Directory | d in d.^contents
}

fact singleContainer {
    all o: Object | #(o.~contents) <= 1
}

fact toAcyclic {
    no a: Alias | a in a.^to
}