sig Object {}

sig Directory extends Object {
    contents: set Object
}

sig File extends Object {}

sig Root extends Directory {}

fact {
    // Partition of Object
    all o: Object | o in Directory or o in File
    no o: Object | o in Directory && o in File

    // No directory contains itself
    all d: Directory | d not in d.contents+

    // All objects reachable from Root
    all o: Object | o in Root.*contents

    // Every non-Root object has exactly one parent directory
    all o: Object - Root | one d: Directory | o in d.contents

    // Root is unique
    one Root
}