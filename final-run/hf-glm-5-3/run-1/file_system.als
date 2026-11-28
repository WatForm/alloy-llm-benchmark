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

fact FilesAreContained {
  all f: File |
    some e: DirEntry |
      e.contents = f and
      some d: Dir | e in d.entries
}

fact ParentDefinition {
  all d: Dir |
    all d2: Dir |
      (some e: d2.entries | e.contents = d) iff d2 = d.parent
}

fact NoDuplicateNames {
  all d: Dir |
    all disj e1, e2: d.entries |
      e1.name != e2.name
}

fact NoParentCycles {
  all d: Dir | d not in d.^parent
}

fact ReachRoot {
  all d: Dir - Root | Root in d.^parent
}

fact RootHasNoParent {
  no Root.parent
}

fact CurIsNotRoot {
  Cur != Root
}

fact EntryInExactlyOneDir {
  all e: DirEntry |
    one d: Dir | e in d.entries
}

fact NonRootDirStructure {
  all d: Dir - Root |
    one d.parent and
    one e: DirEntry | e.contents = d
}