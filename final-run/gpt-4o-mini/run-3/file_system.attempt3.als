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
    all d: Dir | d.parent in lone Dir or d.parent = none
    all de: DirEntry | some d: Dir | de in d.entries implies de.contents in Object
    all fe: File | some de: DirEntry | de.contents = fe and de in d.entries
    all d: Dir | d.parent = lone d' | d'.entries.some(e: DirEntry | e.contents = d)
    all d: Dir | d.entries.name.unique
    no d: Dir | d.parent.parent = d
    all d: Dir | d != Root implies Root in d.*parent
    one Root: Dir | no Root.parent
    lone Cur: Dir | Cur != Root
    all de: DirEntry | de in d.entries implies d in Dir
    all d: Dir | d != Root implies one de: DirEntry | de.contents = d
}

let Root = one Dir {}
let Cur = lone Dir {}