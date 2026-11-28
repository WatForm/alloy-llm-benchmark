abstract sig Object {}
sig Directory extends Object {
    contents: set Object
}
sig File extends Object {}
sig Alias extends File {
    to: one Object
}
one sig Root extends Directory {}

fact {
    no d: Directory | Root in d.contents
}

fact {
    Root.(^contents) = Object - Root
}

fact {
    no d: Directory | d in d.(^contents)
}

fact {
    all o: Object | (lone d: Directory | o in d.contents)
}

fact {
    no a: Alias | a in a.(^to)
}