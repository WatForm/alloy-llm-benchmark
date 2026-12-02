sig Target {}

sig Book {
  addr: Name -> Target
}

sig Addr in Target {}

sig Name in Target {}

sig Alias in Name {}

sig Group in Name {}

fact {
  no Target & Book
  no Addr & Name
  Target = Addr + Name
  no Alias & Group
  Name = Alias + Group
  all b: Book | no n: Name | n in n.^(b.addr)
  all b: Book, a: Alias | lone a.(b.addr)
}