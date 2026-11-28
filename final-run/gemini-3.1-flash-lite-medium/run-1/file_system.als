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
    all f: File | some d: Dir, de: d.entries | de.contents = f
    all d: Dir - Root | d.parent = { p: Dir | some de: p.entries | de.contents = d }
    all d: Dir | all disj de1, de2: d.entries | de1.name != de2.name
    no ^parent & iden
    all d: Dir - Root | Root in d.^parent
    no Root.parent
    all d: Dir - Root | d != Root
    some Cur => Cur != Root
    all de: DirEntry | one d: Dir | de in d.entries
    all d: Dir - Root | (one d.parent) and (one de: DirEntry | de.contents = d)
}