abstract sig Target {}

sig Addr extends Target {}
abstract sig Name extends Target {}

sig Alias, Group extends Name {}

sig Book {
  addr: Name -> Target
}

fact Partition {
  Target = Addr + Name
  no Addr & Name
  Name = Alias + Group
  no Alias & Group
}

fact AcyclicAddr {
  all b: Book | no iden & ^(b.addr)
}

fact AliasMapsToAtMostOneTarget {
  all b: Book, a: Alias | lone a.(b.addr)
}