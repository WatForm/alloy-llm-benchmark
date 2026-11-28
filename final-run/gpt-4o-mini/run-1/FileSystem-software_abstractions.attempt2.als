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
    // Every element of Object is in at least one of these sets
    all o: Object | o in Directory or o in File

    // The Root is not in the contents of any Directory
    no d: Directory | Root in d.contents

    // The Root can reach every Object except itself through iterating the contents relation
    all o: Object - Root | some d: Directory | Root in d.contents or some sub: Object | Root in sub.contents

    // contents is acyclic
    acyclic Directory.contents

    // Every Object is in the contents of at most one Directory
    all o: Object | lone d: Directory | o in d.contents

    // to is acyclic
    acyclic Alias.to
}