```alloy
sig Address {
    addr: String
}

sig Name {
    name: String
}

sig Listing of Address & Name {
    listing: String
}

sig Book {
    entry: set Name
    listed: map Name -> set Listing
}

inv disjoint {
    Listing, Book
}

fact listing_type {
    all b: Book, n: b.entry -> n in {Address, Name}
}

fact listing_unique {
    for b: Book {
        for n: b.entry ->
            select l in b.listed[n] | l.listing == n.name
            assert size(l) <= 1
    }
}

fact lookup_result {
    for b: Book {
        for n: b.entry ->
            let result = select l in Listing where (l.listing == b.addr) | (l.listing == n.name)
            assert n in result
    }
}
```