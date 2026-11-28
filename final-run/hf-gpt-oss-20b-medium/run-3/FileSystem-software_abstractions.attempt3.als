sig Object {}

sig Directory extends Object {
    contents: set Object
}
sig File extends Object {}

sig Alias extends File {
    to: one Object
}

one Root: Directory

fact {
    // Directory and File are disjoint and cover all Objects
    no Directory & File
    all o: Object | (o in Directory) or (o in File)
}

fact {
    // Root is not in the contents of any Directory
    no d: Directory | Root in d.contents
}

fact {
    // Root can reach every other Object via contents
    all o: Object | (o != Root) implies o in contents.*[Root]
}

fact {
    // Each Object appears in the contents of at most one Directory
    all o: Object | #( { d: Directory | o in d.contents } ) <= 1
}

fact {
    // contents relation is acyclic
    no d: Directory | d in contents.+[d]
}

fact {
    // to relation is acyclic
    no a: Alias | a in to.+[a]
}