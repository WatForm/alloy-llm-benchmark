sig Object {}
sig Directory extends Object {}
sig File extends Object {}
one Root: Directory {}
sig contents: Directory -> Object {}

fact {
    Object = Directory + File
}

fact {
    no d: Directory | d in d.contents^+
}

fact {
    Object in Root.contents*
}

fact {
    all o: Object - Root | one d: Directory | o in d.contents
}