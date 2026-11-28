abstract sig Object {}
sig Name {}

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
    no Root.parent
}

fact {
    Cur != Root
}

fact {
    all de: DirEntry | one d: Dir | de in d.entries
}

fact {
    all d: Dir | all de1, de2: d.entries |
        de1 != de2 implies de1.name != de2.name
}

fact {
    all f: File | some de: DirEntry | de.contents = f && some d: Dir | de in d.entries
}

fact {
    no de: DirEntry | de.contents = Root
}

fact {
    all d: Dir | d != Root implies one d.parent
}

fact {
    all d: Dir | d != Root implies
        one de: DirEntry |
            de.contents = d and de in d.parent.entries
}

fact {
    all d: Dir | no (d.(parent.*) & {d})
}

fact {
    all d: Dir | d != Root implies Root in d.parent.^
}