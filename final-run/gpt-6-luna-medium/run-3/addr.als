abstract sig Listing {}

sig Address, Name extends Listing {}

sig Book {
  entry: set Name,
  listed: Name -> set Listing
}

fun lookup[b: Book, n: Name]: set Listing {
  n.^(b.listed)
}

fact ListedDomain {
  all b: Book, n: Name |
    n in b.entry or no n.(b.listed)
}

fact AtMostOneListed {
  all b: Book, n: b.entry |
    lone n.(b.listed)
}

fact LookupNamesAreEntries {
  all b: Book, n: Name |
    (lookup[b, n] & Name) in b.entry
}

fact EntryNamesAreNotLookupResults {
  all b: Book, n: b.entry |
    no (b.entry & lookup[b, n])
}