abstract sig Object {}
abstract sig Name {}

abstract sig File extends Object {}

abstract sig Dir extends Object {
  entries: set DirEntry,
  parent: lone Dir
}

sig DirEntry {
  name: one Name,
  contents: one Object
}

one sig Root extends Dir {}

lone sig Cur extends Dir {}

fact {
  all f: File |
    some d: Dir, de: d.entries |
      de.contents = f
}

fact {
  all d: Dir |
    d.parent = { p: Dir | some de: p.entries | de.contents = d }
}

fact {
  all d: Dir |
    all disj de1, de2: d.entries |
      de1.name != de2.name
}

fact {
  no d: Dir | d in d.^parent
}

fact {
  all d: Dir - Root | Root in d.^parent
}

fact {
  no Root.parent
}

fact {
  all de: DirEntry | one d: Dir | de in d.entries
}

fact {
  all d: Dir - Root |
    one d.parent and one de: DirEntry | de.contents = d
}