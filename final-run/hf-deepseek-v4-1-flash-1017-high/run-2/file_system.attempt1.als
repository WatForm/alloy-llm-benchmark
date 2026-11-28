abstract sig Object {}
sig Name {}
sig DirEntry {
  name: one Name,
  contents: one Object
}
sig File extends Object {}
sig Dir extends Object {
  entries: set DirEntry,
  parent: lone Dir
}
one sig Root extends Dir {}
lone sig Cur extends Dir {}

fact {
  (all f: File | some de: DirEntry | (de.contents = f and (some d: Dir | de in d.entries)))
  and
  (all d: Dir, p: Dir | (d.parent = p) <=> (some e: DirEntry | (e in p.entries and e.contents = d)))
  and
  (all d: Dir, e1, e2: DirEntry | ((e1 in d.entries and e2 in d.entries and e1 != e2) implies e1.name != e2.name))
  and
  (all de: DirEntry | one d: Dir | de in d.entries)
  and
  (all d: (Dir - Root) | (one d.parent and (one de: DirEntry | de.contents = d)))
  and
  (no d: Dir | d in d.^parent)
  and
  (all d: (Dir - Root) | Root in d.^parent)
  and
  (no (Root & Cur))
  and
  (all r: Root | no r.parent)
}