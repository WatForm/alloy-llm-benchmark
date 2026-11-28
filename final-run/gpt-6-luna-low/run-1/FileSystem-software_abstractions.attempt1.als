sig Object {}

sig Directory, File in Object {}

sig Alias in File {
  to: one Object
}

one sig Root in Directory {}

sig DirectoryContents {
  contents: set Object
}

fact Partition {
  Directory & File = none
  Object = Directory + File
}

fact RootContents {
  no d: DirectoryContents | Root in d.contents
}

fact Reachability {
  Object - Root in Root.^contents
}

fact ContentsAcyclic {
  no (iden & ^contents)
}

fact UniqueDirectoryContents {
  all o: Object | lone contents.o
}

fact ToAcyclic {
  no (iden & ^to)
}