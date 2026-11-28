sig Event {}
sig Item {}
sig Person {}

one sig GraduationCeremony extends Event {}
one sig TravelingAbroad extends Event {}
one sig InitiationCeremony extends Event {}
one sig FlowerViewing extends Event {}
one sig Hiking extends Event {}

one sig Shoes extends Item {}
one sig Handkerchief extends Item {}
one sig Shirt extends Item {}
one sig Slacks extends Item {}
one sig Camera extends Item {}

one sig Tanaka extends Person {}
one sig Takeuchi extends Person {}
one sig Ishida extends Person {}
one sig Kasai extends Person {}
one sig Aoyama extends Person {}

event: Person -> Event
item: Person -> Item

fact {
    Event = GraduationCeremony + TravelingAbroad + InitiationCeremony + FlowerViewing + Hiking
    Item = Shoes + Handkerchief + Shirt + Slacks + Camera
    Person = Tanaka + Takeuchi + Ishida + Kasai + Aoyama

    all p: Person | one p.event
    all p: Person | one p.item

    all p1, p2: Person | p1 != p2 implies p1.event != p2.event
    all p1, p2: Person | p1 != p2 implies p1.item != p2.item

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