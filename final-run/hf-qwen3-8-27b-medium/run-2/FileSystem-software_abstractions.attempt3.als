sig Object {}

sig Directory extends Object {
    contents: Object
}

sig File extends Object {}

sig Alias extends File {
    to: one Object
}

one sig Root extends Directory {}

fact {
    no Directory & File
    Object = Directory + File
    Root !in Directory.contents
    Object - Root = Root.^contents
    no d: Directory | d in d.^contents
    all o: Object | #(o.(contents~)) <= 1
    no a: Alias | a in a.^to
}