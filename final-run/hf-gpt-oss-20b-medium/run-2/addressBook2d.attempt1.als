abstract sig Target {}
sig Addr extends Target {}
abstract sig Name extends Target {}
sig Alias extends Name {}
sig Group extends Name {}

sig Book {
  addr: Name -> Target
}

fact NoCycles {
  all b: Book | no n: Name | n in (b.addr.^+)[n]
}

fact AliasAtMostOne {
  all b: Book, a: Alias | lone b.addr[a]
}