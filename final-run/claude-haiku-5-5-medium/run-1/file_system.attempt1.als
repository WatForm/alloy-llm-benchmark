sig Object {}
sig Name {}
sig File extends Object {}
sig Dir extends Object {}

sig DirEntry {
  name: one Name,
  contents: one Object
}

sig Dir_entries_placeholder {}

one sig Root extends Dir {}
lone sig Cur extends Dir {}

fact ObjectPartition {
  no Object & Name
  Object = File + Dir
  no File & Dir
}

fact DirStructure {
  all d: Dir | d.entries = { e: DirEntry | e in d.entries }
}

fact EachFileReferenced {
  all f: File | some e: DirEntry | e.contents = f and (some d: Dir | e in d.entries)
}

fact ParentDefinition {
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

fact CurProperties {
  all c: Cur | c != Root
}

fact EntryOwnership {
  all e: DirEntry | one d: Dir | e in d.entries
}

fact NonRootDirProperties {
  all d: Dir - Root | one d.parent and (one e: DirEntry | e.contents = d)
}