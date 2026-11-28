abstract sig Object {}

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
  Object = File + Dir
}

fact FileContents {
  all f: File |
    some d: Dir |
      some e: DirEntry |
        e in d.entries and e.contents = f
}

fact ParentRelation {
  all d, p: Dir |
    (p in d.parent) iff
      (some e: DirEntry | e in p.entries and e.contents = d)
}

fact UniqueNames {
  all d: Dir, disj e1, e2: d.entries |
    e1.name != e2.name
}

fact AcyclicParent {
  no d: Dir | d in d.^parent
}

fact ReachRoot {
  all d: Dir - Root | Root in d.^parent
}

fact RootHasNoParent {
  no Root.parent
}

fact CurIsNotRoot {
  Cur not in Root
}

fact DirEntryOwnership {
  all e: DirEntry |
    one d: Dir | e in d.entries
}

fact NonRootDirectories {
  all d: Dir - Root |
    one d.parent and
    one e: DirEntry | e.contents = d and
      (some p: Dir | e in p.entries)
}