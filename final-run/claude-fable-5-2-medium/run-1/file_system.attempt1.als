abstract sig Object {}

sig Name {}

sig File extends Object {} {
  some d: Dir | this in d.entries.contents
}

sig Dir extends Object {
  entries: set DirEntry,
  parent: lone Dir
} {
  parent = this.~@contents.~@entries
  all disj e1, e2: entries | e1.name != e2.name
  this not in this.^@parent
  this != Root implies Root in this.^@parent
}

one sig Root extends Dir {} {
  no parent
}

lone sig Cur extends Dir {}

sig DirEntry {
  name: one Name,
  contents: one Object
} {
  one this.~entries
}

fact {
  all d: Dir - Root | one d.parent and one contents.d
}