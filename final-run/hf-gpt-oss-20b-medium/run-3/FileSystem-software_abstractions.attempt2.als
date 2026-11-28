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
    no d: Directory & File
}

fact {
    all o: Object | (o in Directory || o in File)
}

fact {
    no d: Directory | Root in d.contents
}

fact {
    all o: Object | (o != Root => o in contents^* [Root])
}

fact {
    no d: Directory | d in contents^+ [d]
}

fact {
    all o: Object | #( { d: Directory | o in d.contents } ) <= 1
}

fact {
    no a: Alias | a in to^+ [a]
}