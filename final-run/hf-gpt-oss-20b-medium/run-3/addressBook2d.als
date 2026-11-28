sig Target {}

sig Book {}

disjoint Target, Book

sig Addr extends Target {}

sig Name extends Target {}

disjoint Addr, Name

fact TargetPartition {
  all t: Target | t in Addr or t in Name
}

sig Alias extends Name {}

sig Group extends Name {}

disjoint Alias, Group

fact NamePartition {
  all n: Name | n in Alias or n in Group
}

sig Book {
  addr: Name -> lone Target
}

fact NoSelfCycle {
  all b: Book, n: Name | n !in (b.addr^+)[n]
}

fact AliasAtMostOne {
  all b: Book, a: Alias | lone b.addr[a]
}