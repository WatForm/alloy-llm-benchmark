```alloy
sig Object {}
sig Directory {}
sig File {}

re Export extends Object {
    contents : set Object
}

var Root : Directory
var Files : File

pred root {
    Root in Directory
}

pred no_self_loop {
    a : Directory
    a != a
}

pred reachable_from_root {
    x : Object
    x != Root
    x ∈ (Root contents*)
}

pred one_content {
    x : Object
    x != Root
    x ∈ contents of exactly one element
}

pred object_dir_or_file {
    x : Object
    x ∈ Directory or x ∈ File
}

pred no_dir_in_dir {
    a : Directory
    a ∉ (a contents*)
}

pred file_subset_object {
    x : File
    x ∈ Object
}
```