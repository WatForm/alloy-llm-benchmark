sig Set {
    elements: set Element
}

sig Element {}

fact {
    some s1: Set, s2: Set |
        let u = s1.elements + s2.elements |
            no s3: Set | s3.elements = u
}