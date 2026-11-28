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
    all f: File | some de: DirEntry, d: Dir | de.contents = f and de in d.entries

    all d: Dir, dp: Dir | dp in d.parent iff (some de: DirEntry | de in dp.entries and de.contents = d)

    all d: Dir | no disj e1, e2: d.entries | e1.name = e2.name

    no d: Dir | d in d.^parent

    all d: Dir - Root | Root in d.^parent

    no Root.parent

    Cur != Root

    all de: DirEntry | one d: Dir | de in d.entries

    all d: Dir - Root | one d.parent

    all d: Dir - Root | one de: DirEntry | de.contents = d
}