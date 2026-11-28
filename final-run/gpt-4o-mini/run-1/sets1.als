sig Set {
    elements: set Element
}

sig Element {}

fact {
    // Each Set has zero or more Elements
    all s: Set | s.elements in Element

    // There exists a pair of Sets such that the union of their elements is not another Set
    some s1, s2: Set | (s1.elements + s2.elements).elements != s1.elements + s2.elements
}