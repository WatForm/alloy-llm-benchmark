sig Object {}

sig Directory extends Object {}
sig File extends Object {}

sig Alias extends File {}

one sig Root extends Directory {}

sig contents: Directory -> Object {}
sig to: Alias -> one Object {}

fact {
    no Directory & File
    Object = Directory + File
    no Root in contents
    all o: Object - Root | o in Root.*contents
    no contents ** contents
    all o: Object | atMostOne o.~contents
    no to ** to
}