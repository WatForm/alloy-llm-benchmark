sig Object {}

sig Directory extends Object {
    contents: set Object
}

sig File extends Object {}

sig Root extends Directory {}

fact {
    // Partition of Object: each Object is a Directory or a File, but not both
    all o: Object | (o in Directory or o in File)
    no o: Object | (o in Directory and o in File)

    // No directory contains itself (via one or more steps)
    all d: Directory | d not in (d.contents* - d)

    // Every Object is reachable from Root through zero or more contents steps
    all o: Object | o in Root.*contents

    // Every non-Root Object has exactly one parent Directory
    all o: Object - Root | one d: Directory | o in d.contents

    // Exactly one Root exists
    one Root
}