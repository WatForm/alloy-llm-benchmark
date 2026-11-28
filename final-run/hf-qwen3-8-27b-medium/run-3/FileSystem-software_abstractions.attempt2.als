sig Object {}

sig Directory extends Object {}
sig File extends Object {}

sig Alias extends File {}

one sig Root extends Directory {}

sig contents: Directory -> Object {}
sig to: Alias -> Object {}

fact {
    no Directory & File
    Object = Directory + File
    all a: Alias | #a.to = 1
    no d: Directory | Root in d.contents
    all o: Object - Root | o in Root.*contents
    no d: Directory | d in d.*contents
    all o: Object | #o.~contents <= 1
    no a: Alias | a in a.*to
}