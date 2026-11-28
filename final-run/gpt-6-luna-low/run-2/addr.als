sig Listing {}
sig Address, Name extends Listing {}
sig Book {
  entry: set Name,
  listed: Name -> Listing
}

fact ListingPartition {
  Listing = Address + Name
}

fact ListedDomainAndMultiplicity {
  all b: Book | b.listed in b.entry -> Listing
  all b: Book, n: b.entry | lone b.listed[n]
}

fun lookup[b: Book, n: Name]: set Listing {
  n.^(b.listed)
}

fact LookupConstraints {
  all b: Book, n: Name |
    (lookup[b, n] & Name) in b.entry
  all b: Book, n: b.entry |
    n not in lookup[b, n]
}