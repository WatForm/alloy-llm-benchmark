abstract sig Listing {}
sig Address extends Listing {}
sig Name extends Listing {}
sig Book {
    entry: set Name,
    listed: Name -> set Listing
}

fact {
    all b: Book, n: b.entry | lone b.listed[n]
}

fun lookup[b: Book, n: Name]: set Listing {
    n.^(b.listed)
}

fact {
    all b: Book, n: Name | (lookup[b, n] & Name) in b.entry
    all b: Book, n: b.entry | n not in lookup[b, n]
}