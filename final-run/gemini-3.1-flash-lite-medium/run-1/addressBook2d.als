abstract sig Target {}
sig Addr extends Target {}
sig Name extends Target {}

fact {
  Addr + Name = Target
  no Addr & Name
}

abstract sig Alias, Group extends Name {}

fact {
  Alias + Group = Name
  no Alias & Group
}

sig Book {
  addr: Name -> lone Target
}

fact {
  all b: Book | no (^(b.addr)) & iden
}