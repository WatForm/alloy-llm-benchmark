abstract sig Event {}
sig GraduationCeremony extends Event {}
sig TravelingAbroad extends Event {}
sig InitiationCeremony extends Event {}
sig FlowerViewing extends Event {}
sig Hiking extends Event {}

abstract sig Item {}
sig Shoes extends Item {}
sig Handkerchief extends Item {}
sig Shirt extends Item {}
sig Slacks extends Item {}
sig Camera extends Item {}

abstract sig Person {
    event: one Event;
    item: one Item;
}

sig Tanaka extends Person {}
sig Takeuchi extends Person {}
sig Ishida extends Person {}
sig Kasai extends Person {}
sig Aoyama extends Person {}

fact uniqueMappings {
    all p1, p2: Person | p1.event = p2.event => p1 = p2;
    all p1, p2: Person | p1.item = p2.item => p1 = p2;
}

fact personAssignments {
    Tanaka.item = Shirt;
    Takeuchi.item = Slacks;
    Takeuchi.event = FlowerViewing;
}

fact additionalConstraints {
    all p: Person | p.event = InitiationCeremony => p.item = Shoes;
    Ishida.item != Shoes;
    Ishida.event != InitiationCeremony;
    Kasai.event != GraduationCeremony;
    Tanaka.event != GraduationCeremony;
    Aoyama.event != GraduationCeremony && Aoyama.event != Hiking;
    Aoyama.item != Shoes && Aoyama.item != Camera;
}