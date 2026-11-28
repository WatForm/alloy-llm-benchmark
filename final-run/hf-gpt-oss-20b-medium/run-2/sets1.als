sig Set {
    elements: set Element
}

sig Element {}

fact {
    some s1, s2: Set |
        all t: Set | t.elements != (s1.elements + s2.elements)
}