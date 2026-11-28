abstract sig Target {}
sig Addr, Name extends Target {}
fact { Target = Addr + Name }

sig Book {
    addr: Name -> Target
}

sig Alias, Group extends Name {}
fact { Name = Alias + Group }

fact {
    all b: Book, n: Name | no ((b.addr ^+)[n] & n)
    all b: Book, a: Alias | lone (b.addr)[a]
}