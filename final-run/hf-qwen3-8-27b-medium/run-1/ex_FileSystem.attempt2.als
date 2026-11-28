sig Object {}

sig Directory extends Object { contents: Object }

one sig Root extends Directory {}

sig File extends Object {}

fact { Object = Directory + File }
fact { Directory & File = none }
fact { no d: Directory | d in d.contents^+ }
fact { Object = Root.contents^* }
fact { all o: Object - Root | 1 = count {d: Directory | o in d.contents} }