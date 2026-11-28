```alloy
sig Object {
    contents : set Object
}

sig Directory extends Object {
    contents : set Object
}

sig File extends Object {
    alias : set Object
}

sig Alias extends File {
    to : Object
}

var Root : Directory

pred RootIsDirectory {
    Root ∈ Directory
}

pred NonOverlapping {
    all x : Object | x ∈ Directory iff x ∈ File
}

pred EveryObjectInSet {
    all x : Object | x ∈ Object
}

pred AliasIsSubsetOfFile {
    all x : Object | x ∈ Alias implies x ∈ File
}

pred OneRoot {
    Root ∈ {d | d ∈ Directory}
}

pred DirectoryContents {
    all d : Directory | d.contents \= {}
}

pred AliasToObject {
    all a : Alias | a.to \= Object{}
}

pred RootNotInContents {
    all d : Directory | Root ∉ d.contents
}

pred RootReachesAllExceptSelf {
    all x : Object | x ≠ Root implies Root.contents.reachable(x)
}

pred ContentsAcyclic {
    no v : Object | v.contents.reachable(v)
}

pred ObjectInDirectoryAtMostOnce {
    all x : Object | x ∈ Object implies (x ∈ (select {d | d ∈ Directory, x ∈ d.contents}).as_set()) \= true
}

pred AliasAcyclic {
    no v : Alias | v.to.reachable(v)
}
```