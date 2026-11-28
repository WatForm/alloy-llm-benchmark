abstract sig Object {}

sig Directory extends Object {
    contents: set Object
}

one sig Root in Directory {}

sig File extends Object {}

fact {
    no d: Directory | d in d.^contents
    Object in Root.*contents
    all o: Object - Root | one contents.o
}