abstract sig Object {}

sig Directory extends Object {
  contents: set Object
}

sig File extends Object {}

sig Alias extends File {
  to: one Object
}

fact {
  Directory + File = Object
  no Directory & File
}

one sig Root extends Directory {}

fact {
  all d: Directory | Root not in d.contents
  Object - Root = Root.^contents
  no d: Directory | d in d.^contents
  all o: Object | lone d: Directory | o in d.contents
  no a: Alias | a in a.^to
}