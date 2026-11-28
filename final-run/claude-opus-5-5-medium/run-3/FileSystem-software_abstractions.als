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
  no d: Directory | Root in d.contents
  all o: Object - Root | o in Root.^contents
  no o: Object | o in o.^contents
  all o: Object | lone d: Directory | o in d.contents
  no a: Alias | a in a.^to
}