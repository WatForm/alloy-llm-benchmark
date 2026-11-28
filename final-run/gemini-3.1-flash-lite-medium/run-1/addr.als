abstract sig Listing {}
sig Book {
    entry: set Name,
    listed: Name -> lone Listing
}
sig Address extends Listing {}
sig Name extends Listing {}
fact {
    Listing = Address + Name
}
pred lookup[b: Book, n: Name, res: set Listing] {
    res = n.^(b.listed)
}
fact {
    all b: Book, n: b.entry, res: set Listing | {
        lookup[b, n, res] => (res & Name) in b.entry
    }
}
fact {
    all b: Book, n: b.entry, res: set Listing | {
        lookup[b, n, res] => no (res & b.entry)
    }
}