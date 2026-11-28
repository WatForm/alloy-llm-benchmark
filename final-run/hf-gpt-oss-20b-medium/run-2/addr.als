sig Listing {}
sig Address extends Listing {}
sig Name extends Listing {}

fact {
    disj Address, Name
    Listing = Address + Name
}

sig Book {}

entry: Book -> Name
listed: Book -> Name -> Listing

fun lookupFrom[b: Book, l: set Listing] : set Listing {
    let names = l & Name |
        (if names = none then l else l + lookupFrom[b, b.listed[names]])
}

fun lookup[b: Book, n: Name] : set Listing {
    lookupFrom[b, b.listed[n]]
}

fact {
    all b: Book, n: Name | (n in b.entry) implies #(b.listed[n]) <= 1

    all b: Book, n: Name, m: Name | (m in lookup[b,n]) implies m in b.entry

    all b: Book, n: Name | (n in b.entry) implies n not in lookup[b,n]
}