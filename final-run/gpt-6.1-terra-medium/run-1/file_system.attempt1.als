abstract sig Object {}

sig File extends Object {}

sig Dir extends Object {
  entries: set DirEntry,
  parent: lone Dir
}

sig Name {}

sig DirEntry {
  name: one Name,
  contents: one Object
}

one sig Root extends Dir {}

lone sig Cur extends Dir {}

fact {
  all f: File | some d: Dir | f in d.entries.contents

  all d: Dir |
    d.parent = { p: Dir | d in p.entries.contents }

  all d: Dir, disj e1, e2: d.entries |
    e1.name != e2.name

  no d: Dir | d in d.^parent

  all d: Dir - Root | Root in d.^parent

  no Root.parent

  all e: DirEntry | one entries.e

  all d: Dir - Root {
    one d.parent
    one contents.d
  }
}