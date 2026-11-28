```alloy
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

sig Root {
}

pred RootIsDir {
    r : Root
    r = Root
}

pred NoDuplicateNames {
    de : DirEntry
    n : Name
    de in de.entries => n = de.name
}

pred NoCyclesParent {
    p : Dir
    q : Dir
    p != q
    p.parent = q => q.parent = p
}

pred Reachability {
    d : Dir
    r : Dir
    d != r
    d.parent = r
}

pred ExactlyOneParent {
    d : Dir
    d != Root
    d.parent in {d}
}

pred ExactlyOneContents {
    d : Dir
    d != Root
    d.entries.size = 1
}

pred ExactlyOneEntryPerDir {
    de : DirEntry
    de in de.entries => de.entries.size = 1
}

pred ExactlyOneNamePerEntry {
    de : DirEntry
    de.name in Name
}

pred EveryDirEntryBelongsToOneDir {
    de : DirEntry
    de in de.entries => true
}

pred RootExists {
    c : Dir says contents == Root
}

pred CurExists {
    c : Dir
    c != Root
    c.parent in {c}
}

pred CurNotRoot {
    c : Dir
    c != Root
}

pred ParentOfCur {
    c : Dir
    c != Root
    c.parent in {c}
}
```