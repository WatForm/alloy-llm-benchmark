```alloy
module AddrBook

sig Target {}

sig Addr in Target {}

sig Name in Target {}

sig Alias, Group in Name {}

sig Book {
  addr: Name -> Target
}

fact TargetPartition {
  Addr + Name = Target
  no Addr & Name
}

fact NamePartition {
  Alias + Group = Name
  no Alias & Group
}

fact Disjointness {
  no Target & Book
}

fact AcyclicAddr {
  all b: Book | no n: Name | n in n.^(b.addr)
}

fact AliasSingleTarget {
  all b: Book, a: Alias | lone a.(b.addr)
}
```