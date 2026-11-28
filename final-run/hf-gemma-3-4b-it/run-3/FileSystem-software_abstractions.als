```alloy
sig Object {}
sig Directory extends Object {
  contents : set Object
}

sig File extends Object {
  alias : set Object
}

sig Alias extends File {
  to : Object
}

const Root : Directory {
  contents : set Object
}

pred RootIsDirectory {
  # Root is a directory
  Root : Directory
}

pred RootContentsIsNotEmpty {
  # Root's contents are not empty
  Root.contents : set Object
  Root.contents != {}
}

pred EveryObjectIsInDirectory {
  # Every object is in at least one directory
  forall o : Object
  (o in Root.contents) or (exists d : Directory, o in d.contents)
}

pred AliasIsSubsetOfFile {
  # Alias is a subset of File
  Alias : Alias
  Alias in File
}

pred RootIsNotInContents {
  # Root is not in any directory's contents
  Root not in (any d : Directory).contents
}

pred RootReachesEveryObject {
  # Root can reach every object except itself
  forall o : Object
  (o != Root) -> (exists d : Directory, o in d.contents) -> (Root in (any d).contents)
}

predContentsAcyclic {
  # Contents relation is acyclic
  forall d : Directory
  (d.contents) -> (no o, d1 : Object, d1 != d, o in d.contents, d1 in d.contents)
}

predAtMostOneDirectoryPerObject {
  # Every object is in at most one directory
  forall o : Object
  (count (d : Directory | o in d.contents) <= 1)
}

predToAcyclic {
  # to relation is acyclic
  forall a : Alias
  (a.to) -> (no o : Object, o != a.to, a.to in o.contents)
}
```