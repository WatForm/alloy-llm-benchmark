sig Listing {}
sig Book {
  entry: set Name,
  listed: Name -> lone Listing
}

sig Address, Name extends Listing {}

fact ListingPartition {
  Listing = Address + Name
}

fact ListedDomain {
  all b: Book | b.listed in b.entry -> Listing
}

fun lookup[b: Book, n: Name]: set Listing {
  n.((b.listed)^+)
}

fact LookupConstraints {
  all b: Book, n: Name |
    n in lookup[b, n] implies n in b.entry

  all b: Book, n: b.entry |
    no (lookup[b, n] & b.entry)
}