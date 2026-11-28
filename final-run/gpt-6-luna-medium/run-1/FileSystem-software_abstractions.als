sig Object {}

sig Directory in Object {
  contents: set Object
}

sig File in Object {}

sig Alias in File {
  to: one Object
}

one sig Root in Directory {}

fact ObjectPartition {
  no Directory & File
  Object = Directory + File
}

fact RootReachability {
  no contents.Root
  Root.^contents = Object - Root
}

fact ContentsAcyclic {
  no iden & ^contents
}

fact AtMostOneContainingDirectory {
  all o: Object | lone contents.o
}

fact ToAcyclic {
  no iden & ^to
}