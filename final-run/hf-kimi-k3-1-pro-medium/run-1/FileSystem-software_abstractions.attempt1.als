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
  Root not in Directory.contents
  Object - Root in Root.^contents
  no ^contents & iden
  all o: Object | lone contents.o
  no ^to & iden
}