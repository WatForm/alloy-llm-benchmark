abstract sig Object {}

sig Directory extends Object {
  contents: set Object
}

one sig Root extends Directory {}

sig File extends Object {}

fact {
  no d: Directory | d in d.^contents
  all o: Object | o in Root.*contents
  all o: Object - Root | one contents.o
}