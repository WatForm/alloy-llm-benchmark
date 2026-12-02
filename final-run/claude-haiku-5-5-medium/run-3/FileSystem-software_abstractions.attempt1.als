open util/ordering

Actually, no import is needed here. The model is written as follows:

sig Object {}

sig Directory in Object {
  contents: set Object
}

sig File in Object {}

sig Alias in File {
  to: one Object
}

one sig Root in Directory {}

fact ObjectStructure {
  no Directory & File
  Object = Directory + File
  no contents.Root
  Object - Root in Root.^contents
  no iden & ^contents
  all o: Object | lone contents.o
  no iden & ^to
}