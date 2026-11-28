abstract sig Object {}
sig Name {}
sig File extends Object {}
sig Dir extends Object {}
sig DirEntry {}
sig Root extends Dir {}
sig Cur extends Dir {}

rel name: DirEntry -> Name
rel contents: DirEntry -> Object
rel entries: Dir -> DirEntry
rel parent: Dir -> Dir

fact {
    no Object & Name

    File + Dir = Object

    all de: DirEntry | #de.name = 1
    all de: DirEntry | #de.contents = 1
    all d: Dir | #d.parent <= 1

    all f: File | some de: DirEntry, d: Dir | de.contents = f && de in d.entries

    all d: Dir | d.parent = {d2: Dir | some de: DirEntry | de in d2.entries && de.contents = d}

    all d: Dir | all de1, de2: DirEntry | de1 in d.entries && de2 in d.entries && de1.name = de2.name implies de1 = de2

    no d: Dir | d in d.**parent

    all d: Dir - Root | Root in d.^parent

    #Root = 1
    Root.parent = none

    #Cur <= 1
    no Cur & Root

    all de: DirEntry | #de.~entries = 1

    all d: Dir - Root | #d.parent = 1 && #d.~contents = 1
}