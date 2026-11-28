sig Event {}
sig Item {}
sig Person {}

one GraduationCeremony extends Event {}
one TravelingAbroad extends Event {}
one InitiationCeremony extends Event {}
one FlowerViewing extends Event {}
one Hiking extends Event {}

one Shoes extends Item {}
one Handkerchief extends Item {}
one Shirt extends Item {}
one Slacks extends Item {}
one Camera extends Item {}

one Tanaka extends Person {}
one Takeuchi extends Person {}
one Ishida extends Person {}
one Kasai extends Person {}
one Aoyama extends Person {}

fact EventExact {
    Event = GraduationCeremony + TravelingAbroad + InitiationCeremony + FlowerViewing + Hiking
}

fact ItemExact {
    Item = Shoes + Handkerchief + Shirt + Slacks + Camera
}

fact PersonExact {
    Person = Tanaka + Takeuchi + Ishida + Kasai + Aoyama
}

sig event {
    Person: Event
}

sig item {
    Person: Item
}

fact totalAndInjective {
    all p: Person | one p.event
    all p: Person | one p.item
    no p1, p2: Person | p1 != p2 && p1.event = p2.event
    no p1, p2: Person | p1 != p2 && p1.item = p2.item
}

fact specificConstraints {
    Tanaka.item = Shirt
    Takeuchi.item = Slacks
    Takeuchi.event = FlowerViewing
    all p: Person | p.event = InitiationCeremony implies p.item = Shoes
    Ishida.item != Shoes
    Ishida.event != InitiationCeremony
    Kasai.event != GraduationCeremony
    Tanaka.event != GraduationCeremony
    Aoyama.event != GraduationCeremony
    Aoyama.event != Hiking
    Aoyama.item != Shoes
    Aoyama.item != Camera
}