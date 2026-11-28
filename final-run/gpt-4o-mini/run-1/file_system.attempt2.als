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

lone sig Cur extends Dir {}

fact {
    // Every "Object" is either a "File" or a "Dir" (not both)
    all o: Object | (o in File) implies (o !in Dir) 
    
    // Every "File" is the "contents" of at least one "DirEntry" that belongs to the "entries" of some "Dir".
    all f: File | some de: DirEntry | de.contents = f and de in (some d: Dir | d.entries)

    // Every "Dir"'s "parent" is the unique "Dir" whose "entries" contains a "DirEntry" whose "contents" is that "Dir", if one exists.
    all d: Dir | d.parent = lone d2: Dir | some de: d2.entries | de.contents = d
    
    // There are no duplicate "Name"s within one "Dir"'s "entries".
    all d: Dir | no n: Name | some de1, de2: d.entries | de1.name = n and de2.name = n and de1 != de2
    
    // The "parent" relation contains no cycles.
    no c: Dir | c.parent.parent = c

    // Every "Dir" that is not the "Root" can reach the "Root" in one or more steps of the "parent" relation.
    all d: Dir | d != Root implies (d.parent = Root or d.parent.parent = Root)

    // Every "DirEntry" belongs to the "entries" of exactly one "Dir".
    all de: DirEntry | one d: Dir | de in d.entries

    // Every "Dir" other than "Root" has exactly one "parent" and is the "contents" of exactly one "DirEntry".
    all d: Dir | d != Root implies (one d.parent and one de: DirEntry | de.contents = d)
} 

fact {
    // The "Cur" is not the "Root".
    Cur != Root
}