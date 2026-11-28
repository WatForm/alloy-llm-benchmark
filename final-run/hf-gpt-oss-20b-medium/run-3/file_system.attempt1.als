abstract sig Object {}
sig Name {}

disj Object, Name

sig File extends Object {}

sig Dir extends Object {
    entries: set DirEntry
    parent: lone Dir
}

sig DirEntry {
    name: one Name
    contents: one Object
}

lone sig Cur extends Dir {}
one sig Root extends Dir {}

fact {
    // Root has no parent
    no Root.parent
}

fact {
    // Cur, if it exists, is not Root
    no Cur or Cur != Root
}

fact {
    // Every DirectoryEntry belongs to exactly one Dir
    all de: DirEntry | one d: Dir | de in d.entries
}

fact {
    // No duplicate names within one Dir's entries
    all d: Dir | all de1, de2: d.entries |
        (de1.name = de2.name => de1 = de2)
}

fact {
    // Every File is the content of at least one DirEntry
    all f: File | some de: DirEntry | de.contents = f
}

fact {
    // Root is not referenced by any DirEntry
    no de: DirEntry | de.contents = Root
}

fact {
    // Non-root directories have exactly one parent and a unique entry referencing them
    all d: Dir | d != Root implies one d.parent
    all d: Dir | d != Root implies
        one de: DirEntry |
            de.contents = d and de in d.parent.entries
}

fact {
    // No cycles in the parent relation
    all d: Dir | no (d.(parent.*) & {d})
    // Every non-root directory can reach Root
    all d: Dir | d != Root implies Root in d.(parent.^)
}