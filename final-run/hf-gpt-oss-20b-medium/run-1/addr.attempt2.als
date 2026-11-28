abstract sig Listing {}

sig Address extends Listing {}
sig Name extends Listing {}

fact listingPartition {
    all l: Listing | l in Address or l in Name
    disjoint Address, Name
}

sig Book {
    entry: set Name,
    listed: Name -> set Listing
}

fun lookup[b: Book, n: Name] : set Listing {
    { l: Listing | n -> l in b.listed^+ }
}

fact constraints {
    all b: Book, n: Name | n in b.entry implies lone b.listed[n]
    all b: Book, n: Name, l: Listing |
        l in lookup[b, n] and l in Name implies l in b.entry
    all b: Book, n: Name | n in b.entry implies no (lookup[b, n] & Name)
}