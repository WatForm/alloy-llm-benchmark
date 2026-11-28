signature Target {}
signature Addr extends Target {}
signature Name extends Target {}
signature Alias extends Name {}
signature Group extends Name {}

sig Book { addr: Name -> Target }

fact {
    Target & Book = none
    Addr & Name = none
    Target = Addr + Name
    Alias & Group = none
    Name = Alias + Group
    all b: Book, n: Name | n !in (b.addr^+) . n
    all b: Book, a: Alias | b.addr[a] in none + one Target
}