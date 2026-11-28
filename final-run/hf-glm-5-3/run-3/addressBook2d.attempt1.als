abstract sig Target {}
sig Addr extends Target {}
abstract sig Name extends Target {}
sig Alias, Group extends Name {}

sig Book {
  addr : Name -> Target
}

fact acyclic {
  all b : Book | no n : Name | n in n.(^(b.addr))
}

fact aliasIsPoint {
  all b : Book | all a : Alias | lone a.(b.addr)
}