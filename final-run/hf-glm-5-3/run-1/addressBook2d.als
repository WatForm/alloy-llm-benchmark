sig Target {}

abstract sig Addr extends Target {}
abstract sig Name extends Target {}

sig Alias extends Name {}
sig Group extends Name {}

sig Book {
  addr : Name -> Target
}

fact {
  all b : Book | no n : Name | n in n.^(b.addr)
  all b : Book | all a : Alias | lone a.(b.addr)
}