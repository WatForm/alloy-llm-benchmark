abstract sig Target {}
sig Addr extends Target {}
sig Name extends Target {}
sig Alias extends Name {}
sig Group extends Name {}
sig Book {
  addr: Name -> Target
}

fact {
  Target = Addr + Name
  Name = Alias + Group
  no Book & Target
  all b: Book | no n: Name | n in n.^(b.addr)
  all b: Book, a: Alias | lone a.(b.addr)
}