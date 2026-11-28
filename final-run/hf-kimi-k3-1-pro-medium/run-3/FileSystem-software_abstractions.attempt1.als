abstract sig Object {}

sig Directory extends Object {
  contents: set Object
}

sig File extends Object {}

sig Alias extends File {
  to: one Object
}

one sig Root in Directory {}

fact {
  Object = Directory + File
  no Root.~contents
  Object - Root in Root.^contents
  no ^contents & iden
  all o: Object | lone contents.o
  no ^to & iden
}