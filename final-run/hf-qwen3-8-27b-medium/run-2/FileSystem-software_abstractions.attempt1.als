sig Object {}

sig Directory extends Object {}
sig File extends Object {}
sig Alias extends File {}

sig contents: Directory -> Object {}
sig to: Alias -> Object {}

fact {
    no Directory & File
    Object = Directory + File
    one Root: Directory
    Root !in Directory.contents
    Object - Root = Root.^contents
    no x: Object | x in x.^contents
    all o: Object | o.contents~ <= 1
    all a: Alias | a.to != none
    all a: Alias | a.to <= 1
    no x: Object | x in x.^to
}