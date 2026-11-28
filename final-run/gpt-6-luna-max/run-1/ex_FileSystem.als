sig Object {}

sig Directory in Object {
  contents: set Object
}

sig File in Object {}

one sig Root in Directory {}

fact { Object = Directory + File }
fact { no Directory & File }
fact { no d: Directory | d in d.^contents }
fact { Object in Root.*contents }
fact { all o: Object - Root | one contents.o }