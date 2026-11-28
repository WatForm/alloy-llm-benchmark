```alloy
sig Object {
    contents : set Object
}

sig Directory {
    contents : set Object
}

sig File {
}

sig Root {
    isDirectory : true
}

var my : Object

Transition {
    my : Object
}

pred noSelfLoop {
    my in Directory => not (my in my.contents)
}

pred reachableFromRoot {
    my in Object => Root.contents.contains(my)
}

pred exactlyOneDirectory {
    my in Object & my != Root =>
        select (d in Directory where my in d.contents) = 1
}

pred subsetOfObject {
    File < Object
}

pred neitherDirectoryNorFile {
    my in Object => not (my in Directory.contents and my in File)
}
```