signature Set {
    elements: set Element
}

signature Element {}

fact {
    some s1, s2: Set | s1 != s2 implies (s1.elements + s2.elements) not in Set
}