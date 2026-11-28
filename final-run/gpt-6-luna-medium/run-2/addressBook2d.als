sig Target {}

sig Book {
  addr: Name -> Target
}

sig Addr, Name in Target {}

sig Alias, Group in Name {}

fact {
  no (Addr & Name)
  Target = Addr + Name
  no (Alias & Group)
  Name = Alias + Group
}

fact {
  all b: Book |
    no (iden & ^(b.addr))
}

fact {
  all b: Book, a: Alias |
    lone a.(b.addr)
}