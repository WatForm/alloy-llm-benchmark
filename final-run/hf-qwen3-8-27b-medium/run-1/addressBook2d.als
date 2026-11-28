sig Target {}

sig Book {
    addr: Name -> Target
}

sig Addr extends Target {}
sig Name extends Target {}

sig Alias extends Name {}
sig Group extends Name {}

fact {
    Target & Book = none
    Addr & Name = none
    Addr + Name = Target
    Alias & Group = none
    Alias + Group = Name

    all b: Book, n: Name | n !in n.(b.addr).((b.addr)*)

    all b: Book, a: Alias | #a.(b.addr) <= 1
}