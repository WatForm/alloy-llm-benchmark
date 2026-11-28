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
    no Directory & File
    Object = Directory + File
    all d: Directory | Root not in d.contents
    Object - Root in Root.^contents
    no d: Directory | d in d.^contents
    all o: Object | lone d: Directory | o in d.contents
    no a: Alias | a in a.^to
}