abstract sig Target {}
sig Addr, Name extends Target {}
disjoint Addr, Name
fact targetCover { all t: Target | t in Addr or t in Name }

sig Alias extends Name {}
sig Group extends Name {}
disjoint Alias, Group
fact nameCover { all n: Name | n in Alias or n in Group }

sig Book {
  addr: Name -> Target
}

fact NoCycles {
  all b: Book | all n: Name | n not in n.(b.addr.^+)
}

fact AliasAtMostOne {
  all b: Book, a: Alias | lone b.addr[a]
}