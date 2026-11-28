abstract sig Target {}

sig Book {
    addr: Name -> Target
}

sig Addr extends Target {}

abstract sig Name extends Target {}

sig Alias extends Name {}

sig Group extends Name {}

fact {
    all b: Book | no n: Name | n in n.^(b.addr)
    all b: Book, a: Alias | lone a.(b.addr)
}