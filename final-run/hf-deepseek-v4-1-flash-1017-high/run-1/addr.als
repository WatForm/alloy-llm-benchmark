abstract sig Listing {}
sig Address extends Listing {}
sig Name extends Listing {}

sig Book {
  entry: set Name,
  listed: Name -> Listing
}

fun lookup[b: Book, n: Name]: set Listing {
  n.^(b.listed)
}

fact ListedForEntry {
  all b: Book | b.listed in (b.entry -> Listing)
}

fact AtMostOneListingPerEntryName {
  all b: Book, n: b.entry | lone (n.(b.listed))
}

fact LookupNamesAreEntries {
  all b: Book, n: Name | (lookup[b,n] & Name) in b.entry
}

fact NoEntryNameReachesItself {
  all b: Book, n: b.entry | n not in lookup[b,n]
}