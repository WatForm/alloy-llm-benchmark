sig Listing {}
sig Address extends Listing {}
sig Name extends Listing {}

sig Book {}

fact {
    disj Address, Name
    Listing = Address + Name
}

entry: Book -> Name
listed: Book -> Name -> Listing

fun lookupFrom[b: Book, l: set Listing]: set Listing {
    let names = l & Name in
        (if names = none then none else
         b.listed[names] + lookupFrom[b, b.listed[names]])
}

fun lookup[b: Book, n: Name]: set Listing {
    lookupFrom[b, b.listed[n]]
}

fact {
    /* listed entries only for names in entry */
    all b: Book, n: Name | (b.listed[n] != none) implies n in b.entry

    /* at most one listing per name */
    all b: Book, n: Name | #(b.listed[n]) <= 1

    /* if a name is reachable, it is in the entry */
    all b: Book, n: Name, l: Name | (l in lookup[b,n]) implies l in b.entry

    /* names in entry cannot be in lookup result */
    all b: Book, n: Name | (n in b.entry) implies n not in lookup[b,n]
}