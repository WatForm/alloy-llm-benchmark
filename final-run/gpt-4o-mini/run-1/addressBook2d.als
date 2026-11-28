sig Target {}
sig Addr extends Target {}
sig Name extends Target {}

sig Alias {}
sig Group {}

sig Book {
    addr: Name -> Target
}

fact DisjointSets {
    Addr != Name
}

fact Partition {
    Alias + Group = Name
}

fact CompleteMapping {
    all b: Book | 
        no n: Name | n in n.addr[b]
}

fact MappingLimit {
    all b: Book, a: Alias | 
        one t: Target | a.addr[b] = t
}