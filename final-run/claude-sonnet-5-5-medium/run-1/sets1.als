abstract sig Entity {}

sig Set extends Entity {
    elements: set Element
}

sig Element extends Entity {}

pred unionNotSet {
    some s1, s2: Set | no s3: Set | s3.elements = s1.elements + s2.elements
}

fact {
    unionNotSet
}