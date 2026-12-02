abstract sig Object {}
sig Name {}
sig File extends Object {}
sig Dir extends Object {
  entries : set DirEntry,
  parent : lone Dir
}
sig DirEntry {
  name : one Name,
  contents : one Object
}

one sig Root extends Dir {}
lone sig Cur extends Dir {}

fact FileInEntries {
  all f : File | some e : DirEntry | e.contents = f and some d : Dir | e in d.entries
}

fact ParentDef {
  all d : Dir | d.parent = { p : Dir | some e : p.entries | e.contents = d }
}

fact NoDuplicateNames {
  all d : Dir | all disj e1, e2 : d.entries | e1.name != e2.name
}

fact NoCycles {
  no d : Dir | d in d.^parent
}

fact ReachRoot {
  all d : Dir - Root | Root in d.^parent
}

fact RootNoParent {
  no Root.parent
}

fact CurNotRoot {
  Cur != Root
}

fact EntryInOneDir {
  all e : DirEntry | one d : Dir | e in d.entries
}

fact NonRootDir {
  all d : Dir - Root | one d.parent and one e : DirEntry | e.contents = d
}