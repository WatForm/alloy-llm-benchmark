```alloy
sig Object {}

sig Directory in Object {
  contents: set Object
}

sig File in Object {}

one sig Root in Directory {}

fact DirectoryFilePartition {
  Object = Directory + File
  no Directory & File
}

fact NoDirectoryContainsItself {
  no d: Directory | d in d.^contents
}

fact AllReachableFromRoot {
  Object in Root.*contents
}

fact SingleParent {
  all o: Object - Root | one contents.o
}
```