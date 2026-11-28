sig Object {
    contents : set Object
}

sig Directory {
    contents : set Object
}

sig File {
}

pred root {
    r : Object & root in Object
}

pred contents_dir {
    d : Directory
    o : Object
    thisModule(d) & d.contents.contains(o)
}

pred no_self_content {
    d : Directory
    thisModule(d)
    \d in d.contents
}

pred reachable_from_root {
    o : Object
    thisModule(o) & o != root
    reachable(root, o)
}

pred one_content {
    o : Object
    o != root
    (o in contents_dir) => exists(d : Directory) & d.contents.contains(o) & (d.contents.size() == 1)
}

replaces contents_dir with no_self_content

def reachable(start : Object, end : Object) : Boolean {
    reachable_from_root(end)
}