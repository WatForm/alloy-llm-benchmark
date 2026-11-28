abstract sig Object {}
sig Name {}
sig File extends Object {}
sig DirEntry {
    name: one Name,
    contents: one Object
}
sig Dir extends Object {
    entries: set DirEntry,
    parent: lone Dir
}
one sig Root extends Dir {}
lone sig Cur extends Dir {}

fact {
    (all f: File | some e: DirEntry |
        e.contents = f and
        (some d: Dir | e in d.entries))
    and
    (all e: DirEntry | one d: Dir | e in d.entries)
    and
    (all d: Dir |
        d.parent = { p: Dir |
            some e: DirEntry |
                e in p.entries and e.contents = d
        })
    and
    (all d: Dir | all disj e1, e2: d.entries |
        e1.name != e2.name)
    and
    no (iden & ^parent)
    and
    (all d: Dir - Root | Root in d.^parent)
    and
    no Root.parent
    and
    (all d: Dir - Root | one d.parent)
    and
    (all d: Dir - Root | one e: DirEntry | e.contents = d)
}