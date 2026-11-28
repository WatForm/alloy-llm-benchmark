sig Target {}
sig Addr extends Target {}
sig Name extends Target {}
sig Alias extends Name {}
sig Group extends Name {}

sig Book { addr: Name -> Target }

fact {
    Target & Book = none
    Addr & Name = none
    Target = Addr + Name
    Alias & Group = none
    Name = Alias + Group
    all b: Book, n: Name | not n in (b.addr)^ . n
    all b: Book, a: Alias | #b.addr[a] <= 1
}