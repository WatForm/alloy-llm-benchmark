sig Object {}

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

sig Cur extends Dir {}

fact {
  no Root.parent
  #Cur <= 1
  all c: Cur | c != Root
  all de: DirEntry | one d: Dir | de in d.entries
  all d: Dir |
    all de1, de2: DirEntry |
      de1 in d.entries and de2 in d.entries and de1 != de2 =>
        de1.name != de2.name
  all d: Dir | d != Root implies one d.parent
  all d: Dir | d != Root implies
    one e: DirEntry | e.contents = d and
        some d2: Dir | e in d2.entries
  no e: DirEntry | e.contents = Root
  all f: File | some e: DirEntry | e.contents = f
  all d: Dir |
    d != Root implies
      d.parent = (d2: Dir | some e: DirEntry | e.contents = d and e in d2.entries)
  no d: Dir | d in d.^parent
  all d: Dir | d != Root implies Root in d.^parent
}