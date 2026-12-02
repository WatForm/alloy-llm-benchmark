sig Listing {}

sig Address extends Listing {}

sig Name extends Listing {}

sig Book {
  entry: set Name,
  listed: set Name -> set Listing
}

fact ListingPartition {
  Listing = Address + Name
  no Address & Name
}

fact BookDisjointFromListing {
  no Listing & Book
}

fact ListedDomainIsEntry {
  all b: Book | b.listed.Listing in b.entry
}

fun lookup[b: Book, n: Name]: set Listing {
  n.^(b.listed)
}

fact AtMostOneListingPerEntry {
  all b: Book, n: b.entry | lone n.(b.listed)
}

fact ReachableNamesAreEntries {
  all b: Book, n: Name | (lookup[b, n] & Name) in b.entry
}

fact NoEntryNameReachableFromItself {
  all b: Book, n: b.entry | n not in lookup[b, n]
}