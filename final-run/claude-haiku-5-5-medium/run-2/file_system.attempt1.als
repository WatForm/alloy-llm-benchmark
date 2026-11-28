sig Object {}

sig Name {}

sig File extends Object {}

sig Dir extends Object {
  entries: set DirEntry,
  parent: lone Dir
}

sig DirEntry {
  name: one Name,
  contents: one Object
}

one sig Root extends Dir {}

lone sig Cur extends Dir {}

fact ObjectPartition {
  no File & Dir
  Object = File + Dir
}

fact FileInEntry {
  all f: File | some d: Dir, e: d.entries | e.contents = f
}

fact ParentDef {
  all d: Dir | d.parent = { p: Dir | some e: p.entries | e.contents = d }
}

fact NoDuplicateNames {
  all d: Dir | all disj e1, e2: d.entries | e1.name != e2.name
}

fact NoParentCycles {
  no d: Dir | d in d.^parent
}

fact AllReachRoot {
  all d: Dir - Root | Root in d.^parent
}

fact RootProperties {
  no Root.parent
}

fact CurNotRoot {
  all c: Cur | c != Root
}

fact EntryOwnership {
  all e: DirEntry | one d: Dir | e in d.entries
}

fact DirContentsOnce {
  all d: Dir - Root | one parent.(d) implies one e: DirEntry | e.contents = d
  all d: Dir - Root | some e: DirEntry | e.contents = d
  all d: Dir - Root | lone e: DirEntry | e.contents = d
}