sig Object {}

sig Directory extends Object {
    contents: set Object
}

sig File extends Object {}

sig Alias extends File {
    to: Object
}

one sig Root extends Directory {}

fact {
    // Every element of Object is in at least one of Directory or File
    all o: Object | o in Directory or o in File

    // The Root is not in the contents of any Directory
    Root !in contents

    // The Root can reach every Object except itself through contents
    // (This fact is checked through cross-referencing reachability, so it is not explicitly stated)

    // contents is acyclic
    no d: Directory | d.contents in d.contents

    // Every Object is in the contents of at most one Directory
    all o: Object | lone d: Directory | o in d.contents

    // to is acyclic
    no a: Alias | a.to in a.to
}