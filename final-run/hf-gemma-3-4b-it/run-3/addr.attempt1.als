```alloy
sig Address {
    addr: string
}

sig Name {
    name: string
}

sig Listing of Address | Name {
    l: string
}

sig Book {
    entry: set Name
    listed: map Name -> Listing
}

relation listed {
    b: Book
    n: Name
    l: Listing
}

fact {
    all b, n : Book | n in b.entry
}

fact {
    all b : Book | b.listed.size <= 1 for b.entry
}

fact {
    all b, n : Book | n in b.entry implies not (exists l : Listing | l in b.listed)
}

fact {
    all b : Book | all n : b.entry | n in b.listed.keys implies exists l : Listing | l in b.listed.keys
}

fact {
    all b, n : Book | n in b.entry implies (exists l : Listing | l in b.listed.keys implies n in b.entry)
}

fact {
    all b, n : Book | n in b.entry implies (exists l : Listing | l in b.listed.keys implies n in b.entry)
}
```