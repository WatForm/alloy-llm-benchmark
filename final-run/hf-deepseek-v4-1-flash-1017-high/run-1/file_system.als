abstract sig Object {}

sig Name {}

sig File extends Object {}

sig DirEntry {
  name: one Name,
  contents: one Object
}

sig Dir extends Object {
  entries: set DirEntry,
  parent: lone Dir
}

one sig Root extends Dir {}
lone sig Cur extends Dir {}

fact {
  all f: File | (some e: DirEntry | e.contents = f and (some d: Dir | e in d.entries))
  all d: Dir, p: Dir | (some e: DirEntry | e in p.entries and e.contents = d) <=> d.parent = p
  all d: Dir | all e1, e2: DirEntry | (e1 in d.entries and e2 in d.entries and e1 != e2) implies e1.name != e2.name
  all d: Dir | not (d in d.^parent)
  all d: Dir | not (d in Root) implies Root in d.^parent
  no Root.parent
  all de: DirEntry | one d: Dir | de in d.entries
  all d: Dir | not (d in Root) implies ((one p: Dir | p in d.parent) and (one e: DirEntry | e.contents = d))
}