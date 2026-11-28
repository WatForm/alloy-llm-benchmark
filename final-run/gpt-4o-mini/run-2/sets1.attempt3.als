signature Set {
    elements: set Element
}

signature Element {}

fact {
    some s1, s2: Set | s1 != s2 implies not (s1.elements + s2.elements in Set)
}