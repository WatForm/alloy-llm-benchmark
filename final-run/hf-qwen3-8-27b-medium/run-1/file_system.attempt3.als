sig Object {}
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
sig Root extends Dir {}
sig Cur extends Dir {}

fact {
    no Object & Name

    File + Dir = Object

    #Root = 1
    Root.parent = none

    #Cur <= 1
    no Cur & Root

    all f: File | some de: DirEntry, d: Dir | de.contents = f && de in d.entries

    all d: Dir | d.parent = {d2: Dir | some de: DirEntry | de in d2.entries && de.contents = d}

    all d: Dir | all de1, de2: d.entries | de1.name = de2.name implies de1 = de2

    no d: Dir | d in d.**parent

    all d: Dir - Root | Root in d.^parent

    all de: DirEntry | #de.~entries = 1

    all d: Dir - Root | #d.parent = 1 && #d.~contents = 1
}