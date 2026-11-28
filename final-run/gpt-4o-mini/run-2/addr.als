sig Listing {}

sig Address extends Listing {}

sig Name extends Listing {}

sig Book {
    entry: set Name,
    listed: Name -> set Listing
} 

fact DisjointListing {
    // Every Listing element belongs to either Address or Name, but not both
    all l: Listing | (l in Address) implies (l !in Name) and (l in Name) implies (l !in Address)
}

fact BookListed {
    // For every Book and every Name in the book's entry, there is at most one Listing in the book's listed information for that Name
    all b: Book, n: Name | n in b.entry implies #b.listed[n] <= 1
}

fact LookupResult {
    // If a Name is in the resulting from looking up a book and a name, then that name is in that book's entry
    all b: Book, n: Name | n in (b.listed[n]) implies n in b.entry
}

fact NoOverlapInEntry {
    // All names in a book's entry cannot be in the set resulting from looking up that book and the name
    all b: Book, n: Name | n in b.entry implies n !in (b.listed[n])
}