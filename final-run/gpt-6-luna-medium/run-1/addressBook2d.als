abstract sig Target {}

sig Book {
  addr: Name -> Target
}

sig Addr, Name extends Target {}

sig Alias, Group extends Name {}

fact {
  all b: Book |
    no (iden & ^(b.addr)) and
    all a: Alias | lone a.(b.addr)
}