abstract sig Target {}
sig Addr extends Target {}
abstract sig Name extends Target {}
sig Alias extends Name {}
sig Group extends Name {}
sig Book {
  addr: Name -> Target
}

fact {
  all b: Book, n: Name | n not in n.^(b.addr)
}

fact {
  all b: Book, a: Alias | lone a.(b.addr)
}