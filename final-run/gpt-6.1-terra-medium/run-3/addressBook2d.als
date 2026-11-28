abstract sig Target {}

sig Addr extends Target {}

abstract sig Name extends Target {}

sig Alias, Group extends Name {}

sig Book {
  addr: Name -> set Target
}

fact {
  all b: Book, n: Name | n not in n.^(b.addr)
  all b: Book, a: Alias | lone a.(b.addr)
}