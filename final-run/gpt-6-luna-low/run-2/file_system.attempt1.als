abstract sig Object {}

sig Name {}

sig File, Dir extends Object {
  entries: set DirEntry,
  parent: lone Dir
}

sig DirEntry {
  name: one Name,
  contents: one Object
}

one sig Root in Dir {}
lone sig Cur in Dir - Root {}

fact FileContents {
  all f: File |
    some d: Dir, e: d.entries | e.contents = f
}

fact ParentRelation {
  all d: Dir |
    d.parent = { p: Dir | some e: p.entries | e.contents = d }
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

fact DirEntryOwnership {
  all e: DirEntry | one d: Dir | e in d.entries
}

fact NonRootDirectories {
  all d: Dir - Root |
    one d.parent and
    one e: DirEntry | e.contents = d and e in (Dir.entries)
}