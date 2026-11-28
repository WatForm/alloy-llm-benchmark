sig Object {}

sig Directory in Object {
  contents: set Object
}

sig File in Object {}

sig Alias in File {
  to: one Object
}

one sig Root in Directory {}

fact Structure {
  no Directory & File
  Object = Directory + File
}

fact RootAndContents {
  all d: Directory | Root not in d.contents
  Object - Root in Root.^contents
  no x: Object | x in x.^contents
  all o: Object | lone contents.o
}

fact AliasAcyclic {
  no x: Object | x in x.^to
}