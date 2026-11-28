sig Target {}

sig Book {
  addr : Name -> Target
}

sig Addr, Name extends Target {}

sig Alias, Group extends Name {}

fact {
  all b : Book | no n : Name | n in n.^(b.addr)
  all b : Book | all a : Alias | lone a.(b.addr)
}