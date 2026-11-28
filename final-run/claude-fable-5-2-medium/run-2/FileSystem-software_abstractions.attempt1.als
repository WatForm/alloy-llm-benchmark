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
  // Root is not in the contents of any Directory
  no contents.Root

  // Root can reach every Object except itself through contents
  (Object - Root) in Root.^contents

  // contents is acyclic
  no d: Directory | d in d.^contents

  // Every Object is in the contents of at most one Directory
  all o: Object | lone contents.o

  // to is acyclic
  no a: Alias | a in a.^to
}