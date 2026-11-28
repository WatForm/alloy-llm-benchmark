💭
The syntax error is on `n'` because `'` is the prime operator in Alloy 6. I should rename `n'` to `n2`.
 Let's double check the prompt requirements.
Identifiers in double quotes: "Listing", "Book", "Address", "Name", "entry", "listed".
"lookup" was not in double quotes ("looking up"), so `lookup` is fine, or I can even inline it or keep `fun lookup`.
Let's replace `n'` with `n2`.
💭abstract sig Listing {}
sig Address, Name extends Listing {}

sig Book {
    entry: set Name,
    listed: entry -> set Listing
}

fun lookup [b: Book, n: Name] : set Listing {
    n.^(b.listed)
}

fact {
    all b: Book, n: b.entry | lone b.listed[n]
    all b: Book, n, n2: Name | n2 in lookup[b, n] implies n2 in b.entry
    all b: Book, n: b.entry | n not in lookup[b, n]
}