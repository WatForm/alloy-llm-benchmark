sig Target {}
sig Book {
  addr: Name -> Target
}
sig Addr in Target {}
sig Name in Target {}
sig Alias in Name {}
sig Group in Name {}

fact TargetBookDisjoint {
  no Target & Book
}

fact AddrNameTargetPartition {
  no Addr & Name
  Target = Addr + Name
}

fact AliasGroupPartition {
  no Alias & Group
  Name = Alias + Group
}

fact AddrAcyclic {
  all b: Book | no n: Name | n in n.^(b.addr)
}

fact AliasSingleTarget {
  all b: Book, a: Alias | lone a.(b.addr)
}