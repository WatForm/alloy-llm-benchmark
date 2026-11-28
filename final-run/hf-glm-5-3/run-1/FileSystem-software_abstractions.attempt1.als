abstract sig Object {}

sig Directory, File extends Object {}

sig Alias extends File {
  to: one Object
}

one sig Root extends Directory {}

sig Directory extends Object {}

Wait, Directory is declared twice. Let me restructure: put contents in the Directory signature.

abstract sig Object {}

sig Directory, File extends Object {}

sig Alias extends File {
  to: one Object
}

sig DirectoryContents in Directory {}

one sig Root extends Directory {}

Actually, a cleaner approach defines contents as a relation inside Directory:

abstract sig Object {}

sig Directory, File extends Object {}

sig Alias extends File {
  to: one Object
}

one sig Root extends Directory {}

sig Directory {
  contents: set Object
}

But then Directory would extend Object and also have contents — that works since Directory extends Object and adds the contents field:

abstract sig Object {}

sig Directory, File extends Object {}

sig Alias extends File {
  to: one Object
}

one sig Root extends Directory {}

sig Directory extends Object {
  contents: set Object
}

Again duplicate. The correct structure:

abstract sig Object {}

sig Directory, File extends Object {}

sig Alias extends File {
  to: one Object
}

one sig Root extends Directory {}

But where to put contents? Move it into Directory by declaring it as a field of Directory directly:

abstract sig Object {}

sig Directory extends Object {
  contents: set Object
}

sig File extends Object {}

sig Alias extends File {
  to: one Object
}

one sig Root extends Directory {}

fact {
  // Directory and File are non-overlapping and cover Object (guaranteed by abstract/disjoint extends)

  // Root is not in the contents of any Directory
  Root not in Directory.contents

  // Root reaches every Object except itself via contents
  Object - Root = Root.^contents

  // contents is acyclic
  all o: Object | o not in o.^contents

  // Every Object is in contents of at most one Directory
  all o: Object | lone contents.o

  // to is acyclic
  all o: Object | o not in o.^to
}