abstract sig Object {}

sig File, Dir extends Object {}

sig Name {}

sig DirEntry {
  name: one Name,
  contents: one Object
}

one sig Root extends Dir {}
lone sig Cur extends Dir {}

fact {
  no (Object & Name)

  all d: Dir | d.parent = {
    p: Dir |
      some e: DirEntry |
        e in p.entries and e.contents = d
  }

  all e: DirEntry | one d: Dir | e in d.entries

  all d: Dir, e1, e2: DirEntry |
    e1 in d.entries and e2 in d.entries and e1.name = e2.name implies e1 = e2

  all f: File |
    some d: Dir, e: DirEntry |
      e in d.entries and e.contents = f

  no Root.parent
  Cur not in Root

  all d: Dir - Root |
    one d.parent and
    one e: DirEntry | e.contents = d

  no d: Dir | d in d.^parent

  all d: Dir - Root | Root in d.^parent
}

sig Dir {
  entries: set DirEntry,
  parent: lone Dir
}