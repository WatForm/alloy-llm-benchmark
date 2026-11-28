sig Object {}

sig Directory extends Object {
    contents: set Object
}

sig File extends Object {}

sig Root extends Directory {}

fact {
    all o: Object | (o in Directory or o in File)
    no o: Object | (o in Directory and o in File)
    all d: Directory | d not in d.contents+
    all o: Object | o in Root.*contents
    all o: Object - Root | (one d: Directory | o in d.contents)
    one Root
}