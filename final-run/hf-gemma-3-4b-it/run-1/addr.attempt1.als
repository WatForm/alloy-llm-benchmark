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

fact list_relation {
    for b in Book {
        for n in b.entry {
            let l := b.listed[n]
            select l in Listing where (l.listing == b.addr) | (l.listing == n.name)
        }
    }
}

fact lookup_result {
    for b in Book {
        for n in b.entry {
            let result := select l in Listing where (l.listing == b.addr) | (l.listing == n.name)
            for l in result {
                assert n in b.entry
            }
        }
    }
}

fact no_multiple_listings {
    for b in Book {
        for n in b.entry {
            let l := b.listed[n]
            select l in Listing where (l.listing == b.addr) | (l.listing == n.name)
            assert size(l) <= 1
        }
    }
}
```