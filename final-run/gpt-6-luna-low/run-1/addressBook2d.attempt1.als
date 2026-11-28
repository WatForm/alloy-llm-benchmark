sig Target, Book {}

disj sig Addr, Name in Target {}

sig Alias, Group in Name {}

fact {
  Target = Addr + Name
  Name = Alias + Group
}

sig Book {
  addr: Name -> Target
}

fact {
  all b: Book | no n: Name | n in n.^(b.addr)
  all b: Book, a: Alias | lone a.(b.addr)
}