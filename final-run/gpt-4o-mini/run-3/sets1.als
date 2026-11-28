sig Set {
    elements: set Element
}

sig Element {}

fact {
    all s1, s2: Set | s1 != s2 implies (s1.elements + s2.elements) not in Set
}