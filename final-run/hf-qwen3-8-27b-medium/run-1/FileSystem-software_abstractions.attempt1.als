sig Object {}

sig Directory extends Object {}
sig File extends Object {}
sig Alias extends File {}

sig Root extends Directory {}

sig contents: Directory -> Object {}
sig to: Alias -> Object {}

fact {
    Directory disjoint File
    Directory + File = Object
    #Root = 1
    Root !in Directory.contents
    Root.^contents = Object - Root
    all x: Object | x !in x.^contents
    all o: Object | #o.contents~ <= 1
    all a: Alias | #a.to = 1
    all x: Object | x !in x.^to
}