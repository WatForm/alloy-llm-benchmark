sig Object {
    contents : set Object
}

sig Directory {
    contents : set Object
}

sig File {
}

non-rel DirContents {
    a : Directory,
    b : Object
}

var Root : Directory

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
    x reachable from Root
}

pred one_content {
    x : Object
    x != Root
    x in contents of exactly one element
}

pred object_dir_or_file {
    x : Object
    x in Directory or x in File
}

pred no_dir_in_dir {
    a : Directory
    a in contents of a
}

pred file_subset_object {
    x : File
    x in Object
}

sig File' extends Object {
    contents : set Object
}

var Root' : File'

pred root' {
    Root' in File'
}