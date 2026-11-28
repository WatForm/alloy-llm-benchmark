sig Set {
    elements: set Element
}

sig Element {}

fact existence {
    some s1, s2: Set |
        s1 != s2 and
        no s: Set |
            s.elements = s1.elements + s2.elements
}