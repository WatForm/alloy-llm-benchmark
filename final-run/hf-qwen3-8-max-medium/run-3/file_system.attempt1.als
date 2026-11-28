abstract sig Object {}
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
    // Every File is the contents of at least one DirEntry that belongs to the entries of some Dir
    all f: File | some de: DirEntry, d: Dir | de.contents = f and de in d.entries

    // Every Dir's parent is exactly the unique Dir whose entries contains a DirEntry whose contents is that Dir, if one exists
    all d: Dir, d': Dir | d' in d.parent iff (some de: DirEntry | de in d'.entries and de.contents = d)

    // No duplicate Names within one Dir's entries
    all d: Dir | no disj e1, e2: d.entries | e1.name = e2.name

    // The parent relation contains no cycles
    no d: Dir | d in d.^parent

    // Every Dir that is not the Root can reach the Root in one or more steps of the parent relation
    all d: Dir - Root | Root in d.^parent

    // Root has no parent
    no Root.parent

    // Cur is not the Root
    Cur != Root

    // Every DirEntry belongs to the entries of exactly one Dir
    all de: DirEntry | one d: Dir | de in d.entries

    // Every Dir other than Root has exactly one parent
    all d: Dir - Root | one d.parent

    // Every Dir other than Root is the contents of exactly one DirEntry
    all d: Dir - Root | one de: DirEntry | de.contents = d
}