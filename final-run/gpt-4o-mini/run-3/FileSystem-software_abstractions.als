```alloy
sig Object {}

sig Directory extends Object {
    contents: set Object
}

sig File extends Object {}

sig Alias extends File {
    to: one Object
}

one sig Root extends Directory {}

fact {
    // Non-overlapping subsets
    Directory + File = Object

    // Every Object is in at least one of Directory or File
    all o: Object | o in Directory or o in File

    // The Root is not in the contents of any Directory
    all d: Directory | Root !in d.contents

    // The Root can reach every Object except itself through iterating the contents relation
    all o: Object | o != Root implies (Root in o.*contents)

    // contents is acyclic
    no d: Directory | d in d.contents

    // Every Object is in the contents of at most one Directory
    all o: Object | lone d: Directory | o in d.contents

    // to is acyclic
    no a: Alias | a.to in a.*
}
```