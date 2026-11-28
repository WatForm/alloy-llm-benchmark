abstract sig Listing {}
sig Address, Name extends Listing {}

sig Book {
    entry: set Name,
    listed: Name -> set Listing
}

fact {
    all b: Book |
        b.listed in (b.entry -> Listing)

    all b: Book, n: b.entry |
        lone (n.(b.listed))

    all b: Book, n: Name |
        (Name & n.^(b.listed)) in b.entry

    all b: Book, n: b.entry |
        not (n in n.^(b.listed))
}