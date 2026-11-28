```alloy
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

fact RootFacts {
  no d: Directory | Root in d.contents
  Object - Root in Root.^contents
}

fact ContentsFacts {
  no o: Object | o in o.^contents
  all o: Object | lone contents.o
}

fact ToFacts {
  no a: Alias | a in a.^to
}
```