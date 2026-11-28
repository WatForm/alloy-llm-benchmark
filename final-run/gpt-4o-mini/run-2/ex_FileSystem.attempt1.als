abstract sig Object {}

sig Directory extends Object {
    contents: set Object
}

one sig Root extends Directory {}

sig File extends Object {}

fact {
    // Every element of Object is either in Directory or in File
    all o: Object | o in Directory or o in File
  
    // No element can be in both Directory and File
    no Directory & File

    // No directory contains itself
    all d: Directory | d !in d.contents

    // Every element of Object is reachable from Root
    all o: Object | o in Root.contents.*contents
  
    // Every element of Object other than Root is in the contents of exactly one element
    all o: Object - Root | one d: Directory | o in d.contents
}