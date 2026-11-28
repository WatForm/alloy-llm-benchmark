sig Listing {}

sig Address extends Listing {}

sig Name extends Listing {}

sig Book {
    entry: set Name,
    listed: Name -> set Listing
}

pred resultLookUp(b: Book, n: Name, r: set Listing) {
    r = (b.listed[n] + (b.listed[n] & r).listing).closure(b.listed)
}

fact {
    all b: Book, n: Name | n in b.entry implies one(l: Listing | (l in b.listed[n]))
    all b: Book, n: Name | n in resultLookUp(b, n, r) implies n in b.entry
    no n: Name | n in b.entry && n in resultLookUp(b, n, r)
}