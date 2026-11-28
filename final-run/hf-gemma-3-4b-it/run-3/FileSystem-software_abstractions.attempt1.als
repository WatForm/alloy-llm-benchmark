sig Object {
  contents : set Object
}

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

inv Root in Directory
inv Root.contents == {}

inv every o : Object | o in (Root.contents) or exists(d : Directory | o in d.contents)

inv every d : Directory | every o : Object | o in d.contents

inv every f : File | f in (Directory.contents) or f in (Alias.contents)

inv every a : Alias | a in Directory.contents or a in File.contents

inv every d : Directory | contents of d is acyclic

inv every a : Alias | to of a is acyclic

inv every o : Object | o in (contents of some d) <= 1