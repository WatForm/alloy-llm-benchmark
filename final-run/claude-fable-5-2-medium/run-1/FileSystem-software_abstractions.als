abstract sig Object {}

sig Directory extends Object {
  contents: set Object
}

sig File extends Object {}

sig Alias in File {
  to: one Object
}

one sig Root extends Directory {}

fact {
  no contents.Root
}

fact {
  (Object - Root) in Root.^contents
}

fact {
  no d: Directory | d in d.^contents
}

fact {
  all o: Object | lone contents.o
}

fact {
  no a: Alias | a in a.^to
}