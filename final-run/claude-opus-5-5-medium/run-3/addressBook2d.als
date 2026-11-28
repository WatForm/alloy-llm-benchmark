abstract sig Target {}
sig Addr extends Target {}
abstract sig Name extends Target {}
sig Alias, Group extends Name {}

sig Book {
  addr: Name -> Target
}

fact NoSelfReach {
  all b: Book | no n: Name | n in n.^(b.addr)
}

fact AliasAtMostOne {
  all b: Book, a: Alias | lone a.(b.addr)
}