```
sig Object {}

sig Directory extends Object {
  contents: set Object
}

one sig Root extends Directory {}

sig File extends Object {}

fact {
  // Every element of Object is either in Directory or in File, not both
  Object = Directory + File
  no Directory & File

  // No directory contains itself
  no d: Directory | d in d.^contents

  // Every element of Object is reachable from Root
  Object = Root.*contents

  // Every element other than Root is in the contents of exactly one element
  all o: Object - Root | one contents.o
}
```