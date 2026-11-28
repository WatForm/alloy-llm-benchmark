sig Object {}

sig Directory in Object {
  contents: set Object
}

one sig Root in Directory {}

sig File in Object {}

fact Partition {
  (Directory + File) = Object
  no (Directory & File)
}

fact NoSelfReachability {
  no d: Directory | d in d.(^contents)
}

fact ReachableFromRoot {
  Object in Root.(*contents)
}

fact UniqueParent {
  all o: (Object - Root) | one p: Directory | o in p.contents
}