abstract sig Target {}

sig Addr extends Target {}

abstract sig Name extends Target {}

sig Alias extends Name {}

sig Group extends Name {}

sig Book {
  addr: Name -> set Target
}

fact TargetBookDisjoint {
  no (Target & Book)
}

fact AddrNamePartition {
  Addr + Name = Target
  no (Addr & Name)
}

fact AliasGroupPartition {
  Alias + Group = Name
  no (Alias & Group)
}

fact NoNameCycles {
  all b: Book | no n: Name | n in n.(^(b.addr))
}

fact AliasAtMostOne {
  all b: Book, a: Alias | lone a.(b.addr)
}