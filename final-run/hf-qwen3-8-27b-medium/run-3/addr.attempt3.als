sig Listing {}

sig Address extends Listing {}

sig Name extends Listing {}

fact partition { Listing = Address + Name }

sig Book {
    entry: Name,
    listed: Name -> Listing
}

fun lookup(b: Book, n: Name): Listing =
    n . b.listed*

fact domainInEntry { all b: Book | dom b.listed <= b.entry }

fact atMostOne { all b: Book, n: Name | n in b.entry implies #(b.listed[n]) <= 1 }

fact lookupNamesInEntry { all b: Book, n: Name | lookup[b, n] & Name <= b.entry }

fact noEntryNameInLookup { all b: Book, n: Name | n in b.entry implies n !in lookup[b, n] }