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

fact RootHasNoParent {
  no Root.parent
}

fact CurIsNotRoot {
  Cur != Root
}

fact FileHasEntry {
  all f: File | some e: DirEntry | e.contents = f and some d: Dir | e in d.entries
}

fact ParentDefinition {
  all d: Dir, p: Dir | p = d.parent iff some e: DirEntry | e in p.entries and e.contents = d
}

fact NoDuplicateNames {
  all d: Dir, n: Name | lone e: d.entries | e.name = n
}

fact ParentAcyclic {
  all d: Dir | d not in d.^parent
}

fact AllReachRoot {
  all d: Dir - Root | Root in d.^parent
}

fact EntryInExactlyOneDir {
  all e: DirEntry | one d: Dir | e in d.entries
}

fact NonRootDirProperties {
  all d: Dir - Root | one d.parent
  all d: Dir - Root | one e: DirEntry | e.contents = d
}