sig Listing {}
sig Book {
  entry: set Name,
  listed: Name -> set Listing
}
sig Address, Name in Listing {}

fact ListingPartition {
  Listing = Address + Name
  no Address & Name
}

fact ListedEntries {
  all b: Book | b.listed in b.entry -> Listing
}

fact AtMostOneListedPerName {
  all b: Book, n: b.entry | lone n.(b.listed)
}

fact LookupNamesAreEntries {
  all b: Book, n: Name |
    (n.^(b.listed) & Name) in b.entry
}

fact EntryNamesAreNotReachable {
  all b: Book, n: b.entry |
    no (b.entry & n.^(b.listed))
}