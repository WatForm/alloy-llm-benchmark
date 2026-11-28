sig Listing {}

sig Book {
  entry : set Name,
  listed : Name -> Listing
}

sig Address, Name extends Listing {}

fact ListingPartition {
  Listing = Address + Name
}

fact ListedDomain {
  all b : Book | b.listed in b.entry -> Listing
}

fun lookup[b : Book, n : Name] : set Listing {
  n . ^(b.listed)
}

fact AtMostOneListingPerName {
  all b : Book, n : b.entry | lone n.(b.listed)
}

fact ResultNamesInEntry {
  all b : Book, n : Name | lookup[b, n] & Name in b.entry
}

fact EntryNamesNotInResult {
  all b : Book, n : Name | no (b.entry & lookup[b, n])
}