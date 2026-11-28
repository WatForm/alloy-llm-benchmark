abstract sig Object {}
sig File extends Object {}
sig Dir extends Object {
  entries: set DirEntry,
  parent: lone Dir
}
sig Name {}
sig DirEntry {
  name: Name,
  contents: Object
}
sig Root extends Dir {}
sig Cur extends Dir {}

fact OneRoot {
  one Root
}

fact RootNoParent {
  Root.parent = none
}

fact CurAtMostOne {
  #Cur <= 1
  all c: Cur | c != Root
}

fact FileContained {
  all f: File | some e: DirEntry | e.contents = f && some d: Dir | e in d.entries
}

fact DirParentUnique {
  all d: Dir |
    let ps = { p: Dir | some e: DirEntry | e.contents = d && e in p.entries } |
      (ps = {} => d.parent = none) &&
      (ps != {} => (d.parent in ps) && one ps)
}

fact NoDuplicates {
  all d: Dir |
    all e1, e2: d.entries |
      e1 != e2 implies e1.name != e2.name
}

fact NoCycle {
  all d: Dir | no (d.parent+ & d)
}

fact ReachRoot {
  all d: Dir |
    d != Root implies Root in d.parent+
}

fact RootNoContent {
  no e: DirEntry | e.contents = Root
}

fact DirEntryBelongs {
  all e: DirEntry | one d: Dir | e in d.entries
}

fact DirOtherParent {
  all d: Dir - Root | d.parent != none
}

fact DirOtherContentUnique {
  all d: Dir - Root | one e: DirEntry | e.contents = d
}