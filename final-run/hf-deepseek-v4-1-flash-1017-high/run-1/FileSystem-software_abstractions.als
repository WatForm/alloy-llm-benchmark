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
  all d: Directory | Root not in d.contents
}

fact {
  (Object - Root) in Root.(^contents)
}

fact {
  no ((^contents) & iden)
}

fact {
  all o: Object | (lone d: Directory | o in d.contents)
}

fact {
  no ((^to) & iden)
}