abstract sig Object {}

sig Directory extends Object {
    contents: set Object
}

sig File extends Object {}

one sig Root extends Directory {}

fact {
    no d: Directory | d in d.^contents
}

fact {
    Object in Root.*contents
}

fact {
    all o: Object - Root | one d: Directory | o in d.contents
}