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
    // Every Object is either a Directory or a File
    all o: Object | o in Directory or o in File
}

fact {
    // Root is not in the contents of any Directory
    no d: Directory | Root in d.contents
}

fact {
    // Root can reach every Object except itself
    all o: Object | o != Root implies o in contents[Root]
}

fact {
    // Each Object is contained in at most one Directory
    all o: Object | #( { d: Directory | o in d.contents } ) <= 1
}

fact {
    // Acyclicity of the contents relation
    no d: Directory | d in contents^ [d]
}

fact {
    // Acyclicity of the to relation
    no a: Alias | a in to^ [a]
}