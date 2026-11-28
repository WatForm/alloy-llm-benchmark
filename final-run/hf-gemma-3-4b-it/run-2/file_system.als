```alloy
sig Object {
    field File : set string
    field Dir : set string
}

sig Name {
    field name : string
}

sig File {
    field content : Object
}

sig Dir {
    field entries : set DirEntry
    field parent : Dir
    field Root : boolean
    field Cur : boolean
}

sig DirEntry {
    field name : Name
    field contents : Object
}

pred disjoint {
    inv Object.Disjoint(Object, Name)
}

pred file_dir {
    inv every f : File where f in Object implies f.content == File
    inv every d : Dir where d in Object implies d.entries == set DirEntry
}

pred object_file_dir {
    inv every o : Object where o in Object implies o == File or o == Dir
}

pred name_set {
    inv Name
}

pred dir_entry {
    inv DirEntry
    inv every de : DirEntry implies de in DirEntry
}

pred name_contents {
    inv every de : DirEntry implies de.name in Name and de.contents in Object
}

pred entries_dir {
    inv every d : Dir implies d.entries in set DirEntry
}

pred parent_dir {
    inv every d : Dir implies d.parent in Dir
    inv every d : Dir implies d.parent <= 1
}

pred contents_file {
    inv every de : DirEntry implies de.contents in File
}

pred parent_cycle {
    inv every d : Dir implies !d.parent.parent = d
}

pred root_reachability {
    inv every d : Dir implies d != Root implies exists p : Dir where d.parent = p
}

pred single_root {
    inv Root in Object
    inv Root == Dir
    inv Root.Root = true
    inv Root.parent = empty
}

pred single_cur {
    inv every d : Dir implies d != Root implies d.Cur = false
}

pred entries_dir_entry {
    inv every de : DirEntry implies de in entries of some d : Dir implies de in d.entries
}

pred unique_names {
    inv every d : Dir implies every de1 : DirEntry where de1 in d.entries implies every de2 : DirEntry where de2 in d.entries implies de1.name != de2.name
}

pred exactly_one_parent {
    inv every d : Dir implies d != Root implies d.parent = unique d.parent
}

pred exactly_one_contents {
    inv every d : Dir implies d != Root implies exactly one de : DirEntry where de in d.entries implies de.contents = d
}
```