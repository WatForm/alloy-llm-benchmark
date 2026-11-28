sig Target {}
sig Book {}

sig Addr extends Target {}
sig Name extends Target {}

sig Alias extends Name {}
sig Group extends Name {}

addr: Book -> Name -> Target

fact {
    disjoint Target, Book

    disjoint Addr, Name
    Target = Addr + Name

    disjoint Alias, Group
    Name = Alias + Group

    all b: Book, n: Name | n !in n.(b.addr)^+

    all b: Book, a: Alias | #a.(b.addr) <= 1
}