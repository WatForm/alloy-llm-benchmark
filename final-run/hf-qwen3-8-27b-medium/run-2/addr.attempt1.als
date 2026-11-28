abstract sig Listing {}
sig Book {
    entry: Name,
    listed: Name -> Listing
}
sig Address extends Listing {}
sig Name extends Listing {}

fact { Listing = Address + Name }

fact { all b: Book | b.listed.this = b.entry }

fact { all b: Book, n: Name | |b.listed.n| <= 1 }

fact { all b: Book, n: Name | (n.((b.listed & (Name -> Name))* . (b.listed)) & Name) <= b.entry }

fact { all b: Book, n: b.entry | n !in n.((b.listed & (Name -> Name))* . (b.listed)) }