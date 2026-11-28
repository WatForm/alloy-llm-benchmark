sig Object {}

sig File extends Object {}

sig Dir extends Object {
    entries: set DirEntry,
    parent: lone Dir
}

sig Name {}

sig DirEntry {
    name: one Name,
    contents: one Object
}

fact {
    all o: Object | o in File or o in Dir
    all d: Dir | d.parent in Object
    all de: DirEntry | de.contents in Object
    all fe: File | some de: DirEntry | de.contents = fe and de in d.entries
    all d: Dir | some de: DirEntry | de in d.entries and de.contents = d.parent
    all d: Dir | d.entries.name.unique
    no d: Dir | d.parent.parent = d
    all d: Dir | d != Root implies d in some steps of parent
    one Root: Dir | no Root.parent
    lone Cur: Dir | Cur != Root
    all de: DirEntry | de in d.entries implies d in Dir
    all d: Dir | d != Root implies one de: DirEntry | de.contents = d
} 

let Root = one Dir {}

let Cur = lone Dir {}