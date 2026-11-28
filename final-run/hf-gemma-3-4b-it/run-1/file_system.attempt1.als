sig File {
    contents : Object
}

sig Dir {
    entries : set DirEntry
    parent : Dir
}

sig Object {
    kind : {File, Dir}
}

sig Name {
}

sig DirEntry {
    name : Name
    contents : Object
}

reexports {
    File, Dir, Object, Name, DirEntry
}

pred root_exists {
    c : Dir says contents == Root
}

pred no_duplicate_names {
    de : DirEntry
    n : Name
    de in de.entries => n = de.name
}

pred no_cycles {
    p : Dir
    q : Dir
    p != q
    p.parent = q => q.parent = p
}

pred reachability {
    d : Dir
    r : Dir
    d != r
    d.parent = r
}

pred exactly_one_parent {
    d : Dir
    d != Root
    d.parent in {d}
}

pred exactly_one_contents {
    d : Dir
    d != Root
    d.entries.size = 1
}

pred exactly_one_entry_per_dir {
    de : DirEntry
    de in de.entries => de.entries.size = 1
}

pred exactly_one_name_per_entry {
    de : DirEntry
    de.name in Name
}

pred root_is_dir {
    r : Dir
    r = Root
}

pred no_cycles_parent {
    p : Dir
    q : Dir
    p.parent = q => q.parent = p
}

pred exactly_one_cur {
    c : Dir
    c != Root
    c.parent in {c}
}

pred every_dir_entry_belongs_to_one_dir {
    de : DirEntry
    de in de.entries => true
}