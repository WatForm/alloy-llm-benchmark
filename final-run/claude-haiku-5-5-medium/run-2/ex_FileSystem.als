sig Object {
  contents: set Object
}

sig Directory in Object {}

sig File in Object {}

one sig Root in Directory {}

fact DirectoryFilePartition {
  Object = Directory + File
  no Directory & File
}

fact contentsDomain {
  all d: Directory | d.contents in Object
  contents.Object in Directory
}

fact NoDirectoryCycles {
  no d: Directory | d in d.^contents
}

fact RootReachesAll {
  Object in Root.*contents
}

fact UniqueParent {
  all o: Object - Root | one contents.o
}