abstract sig Object {}

sig Directory extends Object {
  contents : set Object
}

sig File extends Object {}

sig Alias extends File {
  to : one Object
}

one sig Root extends Directory {}

fact {
  no d : Directory | Root in d.contents
  Object - Root in Root.^contents
  no o : Object | o in o.^contents
  all o : Object | lone d : Directory | o in d.contents
  no a : Alias | a in a.^to
}