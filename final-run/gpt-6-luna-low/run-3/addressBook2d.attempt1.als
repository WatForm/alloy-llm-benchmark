abstract sig Target {}
sig Addr, Name extends Target {}
abstract sig Name extends Target {}
sig Alias, Group extends Name {}

sig Book {
  addr: Name -> Target
}

fact {
  all b: Book | no iden & ^(b.addr)
  all b: Book, a: Alias | lone a.(b.addr)
}