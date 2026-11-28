sig Set { elements: Element } {}

sig Element {}

fact {
    some s1, s2: Set | s1 != s2 && !exists s3: Set | s3.elements = s1.elements + s2.elements
}