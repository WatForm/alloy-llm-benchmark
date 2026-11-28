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

inv Root : Directory
inv Root.contents : set Object
inv every o : Object | o in Root.contents or (exists d : Directory | o in d.contents)
inv every d : Directory | every o : Object | o in d.contents
inv every f : File | f in (Root.contents) or f in (f.alias.contents)
inv every a : Alias | a in Root.contents or a in (a.to.contents)
inv Root not in Root.contents
inv every o : Object | o in (contents of some d) <= 1
inv contents of Root is {}
inv to of Alias is acyclic
inv contents of Directory is acyclic