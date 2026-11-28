sig Target {}
sig Addr in Target {}
sig Name in Target {}
sig Alias in Name {}
sig Group in Name {}
sig Book { addr: Name -> Target }

fact {
  Addr + Name = Target
  no Addr & Name
  Alias + Group = Name
  no Alias & Group
  all b: Book | no n: Name | (n -> n) in ^(b.addr)
  all b: Book | all a: Alias | lone t: Target | (a -> t) in b.addr
}