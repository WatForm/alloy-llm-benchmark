sig Target {}

sig Addr in Target {}
sig Name in Target {}

sig Alias in Name {}
sig Group in Name {}

sig Book {
  addr: Name -> Target
}

fact {
  no (Addr & Name)
  Target = Addr + Name
  no (Alias & Group)
  Name = Alias + Group
}

fact {
  all b: Book | no n: Name | n in n.^(b.addr)
  all b: Book, a: Alias | lone a.(b.addr)
}