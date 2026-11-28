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
    // Every Object is either a File or a Dir
    all o: Object | o in File or o in Dir

    // Every Dir's parent has a unique DirEntry that references it
    all d: Dir | d.parent = some p: Dir | p.entries.contents = d

    // There are no duplicate Names within one Dir's entries
    all d: Dir | no e1, e2: DirEntry | e1 in d.entries and e2 in d.entries and e1.name = e2.name

    // The parent relation contains no cycles
    no d: Dir | d in d.parent.*

    // Every Dir that is not the Root can reach the Root
    all d: Dir | d != Root implies Root in d.parent.*

    // There is exactly one Root, and Root is a Dir.
    one r: Dir | r = Root and no r.parent

    // There is at most one Cur, which is not the Root, and Cur is a Dir
    lone c: Dir | c != Root

    // Every DirEntry belongs to the entries of exactly one Dir
    all e: DirEntry | some d: Dir | e in d.entries

    // Every Dir other than Root has exactly one parent and is the contents of exactly one DirEntry 
    all d: Dir | d != Root implies (one p: Dir | d.parent = p) and (one e: DirEntry | e.contents = d)
}