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

one sig Root extends Dir {}

lone sig Cur extends Dir {}

fact {
    // Every Object is either a File or a Dir
    all o: Object | o in File or o in Dir

    // Every Dir's parent has a unique DirEntry that references it
    all d: Dir | d.parent = some p: Dir | some e: DirEntry | e in p.entries and e.contents = d

    // There are no duplicate Names within one Dir's entries
    all d: Dir | no e1, e2: DirEntry | e1 in d.entries and e2 in d.entries and e1.name = e2.name

    // The parent relation contains no cycles
    no d: Dir | d in d.parent.*

    // Every Dir that is not the Root can reach the Root
    all d: Dir | d != Root implies Root in d.parent.*

    // Root has no parent
    no Root.parent

    // Every DirEntry belongs to the entries of exactly one Dir
    all e: DirEntry | one d: Dir | e in d.entries

    // Every Dir other than Root has exactly one parent and is the contents of exactly one DirEntry 
    all d: Dir | d != Root implies (one p: Dir | d.parent = p) and (one e: DirEntry | e.contents = d)
}