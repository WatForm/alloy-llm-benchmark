sig Object {
    contents: set Object
}

sig Directory extends Object {}
sig File extends Object {}

one sig Root extends Directory {}

fact NoSelfContain {
    no d: Directory | d in d.^contents
}

fact ReachableFromRoot {
    all o: Object | o in Root.*contents
}

fact UniqueParent {
    all o: Object - Root | one d: Directory | o in d.contents
}

fact Classification {
    all o: Object | (o in Directory or o in File)
}