```alloy
sig Picture {
    loaned : set Client
}

sig Client {
    desires : set Picture
    loaned : set Picture
}

sig Museum {
    permanent : set Picture
    onDisplay : set Picture
}

reka Picture, Client, Museum

property
    all p : Picture such that p in Museum.permanent implies p in Museum.onDisplay
    all c : Client such that c in Museum.loaned implies c in Museum.onDisplay
    all c : Client such that c in Museum.permanent implies c in Museum.loaned
    all pb : Picture such that pb in Museum.onDisplay or pb in Client.loaned implies true
    all c1 c2 : Client such that c1 != c2 implies Client.loaned[c1] no intersection Client.loaned[c2]
    all c : Client such that Client.desires no intersection Museum.permanent
    all c : Client such that all pb : Picture such that pb in Client.desires implies pb in Client.loaned
    all pb : Picture such that pb in any Client.desires implies pb in Client.loaned
    disjoint [Picture, Client, Museum]
    all p : Picture such that p != [] implies p in (Museum.permanent or Client.loaned)
    all c : Client such that c != [] implies Client.desires no intersection Museum.permanent
    all pb : Picture such that pb in Client.desires implies pb in Client.loaned
    all pb : Picture such that pb in any Client.desires implies pb in Client.loaned
    all p : Picture such that p != [] implies (p in Museum.permanent or p in Client.loaned)
    all c : Client such that c != [] implies Client.desires no intersection Museum.permanent
    all c1 c2 : Client such that c1 != c2 implies Client.loaned[c1] no intersection Client.loaned[c2]
    all pb : Picture such that pb != [] implies (pb in Museum.onDisplay or pb in Client.loaned)
    all c : Client such that c != [] implies Client.desires no intersection Museum.permanent
    all pb : Picture such that pb != [] implies (pb in Museum.permanent or pb in Client.loaned)
    all c : Client such that c != [] implies Client.desires no intersection Museum.permanent
```