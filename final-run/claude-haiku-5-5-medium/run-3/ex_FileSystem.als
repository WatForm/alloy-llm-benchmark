sig Object {
  contents: set Object
}

sig Directory in Object {}

sig File in Object {}

one sig Root in Directory {}

fact DirectoryContents {
  all d: Directory | d.contents in Object
}

fact ObjectPartition {
  Object = Directory + File
  no Directory & File
}

fact NoDirectoryCycles {
  no d: Directory | d in d.^contents
}

fact RootReachability {
  Object in Root.*contents
}

fact UniqueParent {
  all o: Object - Root | one contents.o
}