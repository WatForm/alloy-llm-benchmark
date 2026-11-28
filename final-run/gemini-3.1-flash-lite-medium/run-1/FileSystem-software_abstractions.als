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
    Object = Directory + File
    all d: Directory | Root !in d.contents
    Object - Root = Root.^contents
    no ^contents & iden
    all o: Object | lone d: Directory | o in d.contents
    no ^to & iden
}