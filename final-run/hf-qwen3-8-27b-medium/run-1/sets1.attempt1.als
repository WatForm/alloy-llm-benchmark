sig Set {}
sig Element {}

disj Set, Element

sig elements: Set -> Element {}

fact {
    some s1, s2: Set: no s3: Set { s3.elements = s1.elements + s2.elements }
}