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
  Object = Directory + File
  no Directory & File
}

fact RootConstraints {
  no contents.Root
  Root.^contents = Object - Root
}

fact ContentsConstraints {
  no iden & ^contents
  all o: Object | lone contents.o
}

fact ToAcyclic {
  no iden & ^to
}