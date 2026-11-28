hthinking
 Let's craft the Alloy specification according to the exact prompt.
- "Target", "Book", "Addr", "Name", "Alias", "Group", "addr"
- "Target" partitioned by "Addr" and "Name".
- "Name" partitioned by "Alias" and "Group".
- "Book" has `addr: Name -> Target`.
- Acyclic fact on `b.addr`.
- Alias maps to at most one Target (`lone a.(b.addr)`).
abstract sig Target {}

sig Addr extends Target {}

abstract sig Name extends Target {}

sig Alias, Group extends Name {}

sig Book {
    addr: Name -> Target
}

fact {
    all b: Book, n: Name | n not in n.^(b.addr)
    all b: Book, a: Alias | lone a.(b.addr)
}