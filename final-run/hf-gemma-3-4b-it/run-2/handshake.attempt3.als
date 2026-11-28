```alloy
sig Person {
    spouse : Person
    shaken : set Person
}

has_single spouse

instance Jocelyn {
    spouse := Hilary
    shaken := {}
}

instance Hilary {
    spouse := Jocelyn
    shaken := {}
}

fact {
    all p : Person | p.spouse != p.shaken
}

fact {
    all p1, p2 : Person | p1 != p2 & p1.spouse = p2.spouse => p2.spouse = p1.spouse
}

fact {
    all p1, p2 : Person | p1.spouse != p2.spouse
}

fact {
    all p : Person | p.spouse.spouse = p
}

fact {
    all p : Person | p.spouse != p
}

fact {
    all p1, p2 : Person | p1 != p2 & count(p1.shaken) != count(p2.shaken)
}

fact {
    all p : Person | p != Jocelyn & count(p.shaken) != count(Hilary.shaken)
}
```