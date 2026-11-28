abstract sig Object {}
sig File extends Object {}
sig Dir extends Object {}
sig Name {}
sig DirEntry {
    name: one Name,
    contents: one Object
}
sig Root extends Dir {}
one sig Cur in Dir {} {
    this not in Root
}

fact {
    all f: File | some d: Dir | some de: d.entries | de.contents = f
    all d: Dir | d.parent = { p: Dir | some de: p.entries | de.contents = d }
    all d: Dir | all disj de1, de2: d.entries | de1.name != de2.name
    all d: Dir | d not in d.^parent
    all d: Dir - Root | Root in d.^parent
    no Root.parent
    all de: DirEntry | one d: Dir | de in d.entries
    all d: Dir - Root | one d.parent and one de: DirEntry | de.contents = d
}

sig Dir {
    entries: set DirEntry,
    parent: lone Dir
}