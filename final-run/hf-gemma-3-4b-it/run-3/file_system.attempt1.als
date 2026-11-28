```alloy
sig Object {
    -- Every "File" and every "Dir" is in "Object", and every "Object" is either a "File" or a "Dir" (not both).
    elems : set Object
}

sig Name {
    -- There is a set called "Name".
}

sig File extends Object {}

sig Dir extends Object {
    -- Each "Dir" has:
    -- - an "entries" relation to a set of "DirEntry" elements,
    -- - a "parent" relation to at most one "Dir".
    entries : set DirEntry
    parent : set Dir
}

sig DirEntry {
    -- Each "DirEntry" has:
    -- - a "name" relation to exactly one "Name",
    -- - a "contents" relation to exactly one "Object".
    name : name
    contents : object
}

pred name_uniq {
    c : DirEntry
    ci : Dir
    i : set DirEntry
    for e in i :
        if e.name != c.name then false else true
}

pred contents_uniq {
    c : DirEntry
    ci : Dir
    i : set DirEntry
    for e in i :
        if e.contents != c.contents then false else true
}

pred entries_in_dir {
    c : Dir
    i : set DirEntry
    for e in i :
        if e.entries != c.entries then false else true
}

pred parent_relation_no_cycle {
    c : Dir
    p : Dir
    i : set DirEntry
    for e in i :
        if e.parent != c then false else true
}

pred parent_to_root {
    c : Dir
    if c != Root then
        exists e : DirEntry
        : e.parent == c
        exists d : Dir
        : d == Root
        and e.contents == d
    else true
}

pred no_duplicate_names {
    c : Dir
    i : set DirEntry
    for e in i :
        if e.name == c.name then false else true
}

pred exactly_one_parent {
    c : Dir
    if c != Root then
        c.parent.entries == c.entries
    else true
}

pred contents_of_entry {
    c : Dir
    i : set DirEntry
    for e in i :
        if e.contents != c then false else true
}

pred root_is_dir {
    Root : Dir
}

pred at_most_one_cur {
    Cur : Dir
}

pred entry_in_exactly_one_dir {
    c : Dir
    i : set DirEntry
    for e in i :
        e.entries == c.entries
}

pred disjoint_sets {
    !c : Dir
    !d : Dir
    c != d and c in Object and d in Object
}
```