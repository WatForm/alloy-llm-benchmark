sig Object {}

sig Directory extends Object {
    contents: set Object
}

one sig Root extends Directory {}

sig File extends Object {}

fact partition {
    all o: Object | o in Directory or o in File
    no Directory & File
}

fact noLoop {
    no d: Directory | d in d.^contents
}

fact reachable {
    all o: Object | o in Root.*contents
}

fact oneParent {
    all o: Object - Root | one d: Directory | o in d.contents
}