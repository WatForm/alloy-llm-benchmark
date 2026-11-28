abstract sig Object {}

sig Name {}

sig File extends Object {}

sig Dir extends Object {
    entries: set DirEntry,
    parent: lone Dir
}

sig DirEntry {
    name: one Name,
    contents: one Object
}

one sig Root extends Dir {}

lone sig Cur extends Dir {}

fact {
    all f: File |
        some d: Dir, e: d.entries |
            e.contents = f

    all d: Dir |
        d.parent = { p: Dir | some e: p.entries | e.contents = d }

    all d: Dir, disj e1, e2: d.entries |
        e1.name != e2.name

    no d: Dir | d in d.^parent

    all d: Dir - Root |
        Root in d.^parent

    no Root.parent

    Cur != Root

    all e: DirEntry |
        one d: Dir | e in d.entries

    all d: Dir - Root | {
        one d.parent
        one e: DirEntry | e.contents = d
    }
}