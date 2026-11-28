abstract sig Object {}

sig Directory, File extends Object {}

sig Alias extends File {
  to: one Object
}

one sig Root in Directory {}

sig Directory in Object {
  contents: set Object
}

fact {
  Root not in Directory.contents
  Object - Root in Root.^contents
  no iden & ^contents
  all o: Object | lone contents.o
  no iden & ^to
}