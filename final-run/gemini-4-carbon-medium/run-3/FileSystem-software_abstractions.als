abstract sig Object {}

sig Directory extends Object {
    contents: set Object
}

one sig Root extends Directory {}

sig File extends Object {}

sig Alias in File {
    to: one Object
}

fact {
    Root not in Directory.contents
    Object - Root in Root.^contents
    no iden & ^contents
    all o: Object | lone contents.o
    no iden & ^to
}