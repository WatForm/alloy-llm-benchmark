sig Object {}
sig Directory extends Object { contents: Object }
sig File extends Object {}
sig Alias extends File { to: one Object }
one Root extends Directory {}

fact {
    Directory & File = none
    Directory + File = Object
    Root !in Directory.contents
    Root.^contents = Object - Root
    all x: Object | x !in x.^contents
    all o: Object | #o.contents~ <= 1
    all x: Object | x !in x.^to
}