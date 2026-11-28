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
sig Cur extends Dir {}

fact {
    /* Root has no parent */
    no Root.parent
    /* Cur is not Root */
    all c: Cur | c != Root
    /* At most one Cur */
    #Cur <= 1
    /* Every DirEntry belongs to entries of exactly one Dir */
    all de: DirEntry | one d: Dir | de in d.entries
    /* No duplicate names within one Dir's entries */
    all d: Dir | all de1, de2: DirEntry |
        de1 in d.entries and de2 in d.entries and de1 != de2 => de1.name != de2.name
    /* Each non-root Dir has exactly one parent */
    all d: Dir | d != Root implies one d.parent
    /* Each non-root Dir is contents of exactly one DirEntry */
    all d: Dir | d != Root implies
        one e: DirEntry | e.contents = d and some d2: Dir | e in d2.entries
    /* Root is not contents of any DirEntry */
    no e: DirEntry | e.contents = Root
    /* Every File is contents of at least one DirEntry */
    all f: File | some e: DirEntry | e.contents = f
    /* Parent relation determined by the DirEntry that contains the Dir */
    all d: Dir | d != Root implies
        d.parent = (some d2: Dir | some e: DirEntry | e.contents = d and e in d2.entries)
    /* No cycles in the parent relation */
    no d: Dir | d in d.^parent
    /* Every non-root Dir can reach Root via parent steps */
    all d: Dir | d != Root implies Root in d.^parent
}