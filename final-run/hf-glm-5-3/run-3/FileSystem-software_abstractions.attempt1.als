```
abstract sig Object {}

sig Directory extends Object {
    contents : set Object
}

sig File extends Object {}

sig Alias extends File {
    to : one Object
}

one sig Root extends Directory {}

fact RootNotContained {
    all d : Directory | Root not in d.contents
}

fact RootReachesAll {
    all o : Object - Root | o in Root.*contents
}

fact ContentsAcyclic {
    all d : Directory | d not in d.^contents
}

fact AtMostOneParent {
    all o : Object | lone d : Directory | o in d.contents
}

fact ToAcyclic {
    all a : Alias | a not in a.^to
}
```