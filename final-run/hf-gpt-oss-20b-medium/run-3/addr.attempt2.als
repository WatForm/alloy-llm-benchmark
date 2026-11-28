sig Listing {}
sig Book {
    entry: set Name
    listed: Name -> set Listing
}
sig Address extends Listing {}
sig Name extends Listing {}

fact ListingCompleteness {
    all l: Listing | l in Address + Name
}

fact ListedOnEntryOnly {
    all b: Book, n: Name | n not in b.entry => b.listed[n] = none
}

fact OneListingPerName {
    all b: Book, n: Name | n in b.entry => #(b.listed[n]) <= 1
}

fun lookup[b: Book, n: Name] : set Listing {
    {n} . b.listed^
}

fact ResultNamesInEntry {
    all b: Book, s: Name, n: Name | n in lookup[b, s] => n in b.entry
}

fact NoEntryNamesInResult {
    all b: Book, s: Name | (b.entry & lookup[b, s]) = none
}