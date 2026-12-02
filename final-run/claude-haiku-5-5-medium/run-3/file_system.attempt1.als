```alloy
module FileSystem

sig Object {}

sig Name {}

fact DisjointObjectName {
  no Object & Name
}

sig File in Object {}

sig Dir in Object {
  entries: set DirEntry,
  parent: lone Dir
}

fact ObjectIsFileOrDir {
  Object = File + Dir
  no File & Dir
}

sig DirEntry {
  name: one Name,
  contents: one Object
}

one sig Root in Dir {}

lone sig Cur in Dir {}

fact RootProperties {
  no Root.parent
}

fact CurProperties {
  all c: Cur | c != Root
}

fact FileContentsInDirEntry {
  all f: File | some e: DirEntry | e.contents = f and (some d: Dir | e in d.entries)
}

fact ParentDefinition {
  all d: Dir | d.parent = { p: Dir | some e: p.entries | e.contents = d }
}

fact NoDuplicateNamesInDir {
  all d: Dir | all disj e1, e2: d.entries | e1.name != e2.name
}

fact ParentAcyclic {
  no d: Dir | d in d.^parent
}

fact NonRootReachesRoot {
  all d: Dir - Root | Root in d.^parent
}

fact DirEntryInExactlyOneDir {
  all e: DirEntry | one d: Dir | e in d.entries
}

fact NonRootDirProperties {
  all d: Dir - Root | one d.parent and (one e: DirEntry | e.contents = d)
}
```