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

one sig Root extends Dir {
    parent = none
}

lone sig Cur extends Dir {
    Cur != Root
}

fact {
    all o: Object | (o in File) implies (o !in Dir) 

    all f: File | some de: DirEntry | de.contents = f and de in (some d: Dir | d.entries)

    all d: Dir | d.parent = lone d2: Dir | some de: d2.entries | de.contents = d

    all d: Dir | no n: Name | some de1, de2: d.entries | de1.name = n and de2.name = n and de1 != de2

    no c: Dir | c.parent.parent = c

    all d: Dir | d != Root implies (d.parent = Root or d.parent.parent = Root)

    all de: DirEntry | one d: Dir | de in d.entries

    all d: Dir | d != Root implies (one d.parent and one de: DirEntry | de.contents = d)
}