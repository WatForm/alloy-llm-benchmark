abstract sig Object {}

sig Directory extends Object {
  contents: set Object
}

one sig Root extends Directory {}

sig File extends Object {}

fact NoSelfContainment {
  no d: Directory | d in d.^contents
}

fact AllReachableFromRoot {
  Object in Root.*contents
}

fact ExactlyOneParent {
  all o: Object - Root | one contents.o
}