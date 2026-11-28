sig Target {}

sig Addr extends Target {}

sig Name extends Target {}

sig Alias {}

sig Group {}

sig Book {
    addr: Name -> lone Target
}

fact DisjointSets {
    Addr + Name = Target
    Addr & Name = none
}

fact Partition {
    Alias in Name
    Group in Name
}

fact NoSelfReachability {
    all b: Book | all n: Name | n in b.addr.n => n not in b.addr.n
}

fact AliasMapping {
    all b: Book, a: Alias | some n: Name | a in n implies lone b.addr.n
}