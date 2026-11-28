sig Object {}
sig Name {}
sig File extends Object {}
sig Dir extends Object {
    entries: DirEntry,
    parent: lone Dir
}
sig DirEntry {
    name: one Name,
    contents: one Object
}
sig Root extends Dir {}
sig Cur extends Dir {}

fact {
    Object = File + Dir
    #Root = 1
    #Cur <= 1
    all f: File | some e: DirEntry, d: Dir | e.contents = f && e in d.entries
    all d: Dir | d.parent = { d2: Dir | some e: DirEntry | e in d2.entries && e.contents = d }
    all d: Dir | all e1, e2: d.entries | e1.name = e2.name => e1 = e2
    no ^Dir.parent & Iden
    all d: Dir - Root | Root in d.^parent
    no Root.parent
    all e: DirEntry | one d: Dir | e in d.entries
    all d: Dir - Root | one d.parent
    all d: Dir - Root | one e: DirEntry | e.contents = d
}