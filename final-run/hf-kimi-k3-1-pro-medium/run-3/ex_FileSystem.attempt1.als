sig Object {}

sig Directory extends Object {
  contents: set Object
}

one sig Root in Directory {}

sig File extends Object {}

fact {
  Object = Directory + File
  no Directory & File
}

fact {
  all d: Directory | d not in d.^contents
}

fact {
  Object in Root.*contents
}

fact {
  all o: Object - Root | one contents.o
}