sig Set { elements: Element }
sig Element {}

disj Set, Element

fact {
    some s1, s2: Set | s1 != s2 && all s: Set | s.elements != s1.elements + s2.elements
}