abstract sig Object {}

sig Directory extends Object {
  contents: set Object
}

sig File extends Object {}

sig Alias extends File {
  to: one Object
}

one sig Root extends Directory {}

fact Constraints {
  Object = Directory + File
  all d: Directory | Root not in d.contents
  (Object - Root) = Root.^contents
  all d: Directory | d not in d.^contents
  all o: Object | lone d: Directory | o in d.contents
  all a: Alias | a not in a.^to
}