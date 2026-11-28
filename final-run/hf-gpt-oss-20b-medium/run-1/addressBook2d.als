abstract sig Target {}
sig Addr, Name extends Target {}
fact { Target = Addr + Name }

sig Alias, Group extends Name {}
fact { Name = Alias + Group }

sig Book {
    addr: Name -> Target
}

fact { all b: Book, n: Name | no (n.(b.addr^+) & n) }

fact { all b: Book, a: Alias | lone (b.addr)[a] }