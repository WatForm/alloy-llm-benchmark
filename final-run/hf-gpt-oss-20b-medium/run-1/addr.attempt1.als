abstract sig Listing {}

sig Address extends Listing {}
sig Name extends Listing {}

sig Book {
    entry: set Name,
    listed: Name -> lone Listing
}

fun listedRel[b: Book] : Listing -> Listing {
    { s1, s2 | s1 in Name and s2 in b.listed[s1] }
}

fun lookup[b: Book, n: Name] : set Listing {
    (((n -> n) . listedRel[b]) * - (n -> n))[n]
}

fact constraints {
    // For each book and name in its entry at most one listing
    all b: Book, n: Name | n in b.entry implies lone b.listed[n]

    // If a name is reachable then it must be in entry
    all b: Book, n: Name, l: Listing |
        (l in lookup[b, n] and l in Name) implies l in b.entry

    // No names in entry are reachable
    all b: Book, n: Name | n in b.entry implies no (lookup[b, n] & Name)
}