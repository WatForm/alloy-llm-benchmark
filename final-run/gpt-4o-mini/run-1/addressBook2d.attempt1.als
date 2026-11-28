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
        no name: Name | name in name.addr[b] 
}

fact MappingLimit {
    all b: Book, a: Alias | some name: Name | addr[b] = target
}