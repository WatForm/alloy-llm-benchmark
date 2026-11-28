sig Object {}

sig Directory in Object {
    contents: set Object
}

sig File in Object {}

sig Alias in File {
    to: one Object
}

one sig Root in Directory {}

fact {
    no (Directory & File)
    Object = Directory + File
    no contents.Root
    Object - Root = Root.^contents
    no d: Directory | d in d.^contents
    all o: Object | lone contents.o
    no a: Alias | a in a.^to
}