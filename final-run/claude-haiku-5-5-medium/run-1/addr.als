sig Listing {}
sig Address extends Listing {}
sig Name extends Listing {}

fact ListingPartition {
  Listing = Address + Name
  no Address & Name
}

sig Book {
  entry: set Name,
  listed: Name -> Listing
}

fact ListedDomain {
  all b: Book | b.listed.univ in b.entry
}

fun lookup[b: Book, n: Name]: set Listing {
  n.^(b.listed)
}

fact ListedAtMostOne {
  all b: Book, n: b.entry | lone n.(b.listed)
}

fact ReachableNamesInEntry {
  all b: Book, n: Name, x: Name | x in lookup[b, n] implies x in b.entry
}

fact EntryNotReachableFromItself {
  all b: Book, n: b.entry | no (b.entry & lookup[b, n])
}