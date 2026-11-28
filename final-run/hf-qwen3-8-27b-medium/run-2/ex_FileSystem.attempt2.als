sig Object {}

sig Directory extends Object {
    contents: Object
}

sig Root extends Directory {}

sig File extends Object {}

fact {
    #Root = 1
    Object = Directory + File
    Directory & File = none
    all d: Directory | not d in d.^+contents
    Object = Root.(id + ^contents)
    all o: Object - Root | #o.~contents = 1
}