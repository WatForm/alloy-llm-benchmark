abstract sig Object {}

sig Directory extends Object {
  contents: set Object
}

sig File extends Object {}

sig Alias in File {
  to: one Object
}

one sig Root in Directory {}

fact {
  Root not in Directory.contents
  Root.^contents = Object - Root
  no o: Object | o in o.^contents
  all o: Object | lone contents.o
  no a: Alias | a in a.^to
}