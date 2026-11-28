```alloy
abstract sig Object {}

sig Directory extends Object {
  contents: set Object
}

sig File extends Object {}

sig Alias extends File {
  to: one Object
}

one sig Root extends Directory {}

fact {
  // Root is not in the contents of any Directory
  Root not in Directory.contents

  // Root can reach every Object except itself through iterating contents
  Object - Root = Root.^contents

  // contents is acyclic
  all o: Object | o not in o.^contents

  // Every Object is in the contents of at most one Directory
  all o: Object | lone d: Directory | o in d.contents

  // to is acyclic
  all o: Object | o not in o.^to
}
```