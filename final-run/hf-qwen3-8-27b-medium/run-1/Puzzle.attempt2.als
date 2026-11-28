sig Event {}
sig Item {}
sig Person {}

sig GraduationCeremony extends Event {}
sig TravelingAbroad extends Event {}
sig InitiationCeremony extends Event {}
sig FlowerViewing extends Event {}
sig Hiking extends Event {}

sig Shoes extends Item {}
sig Handkerchief extends Item {}
sig Shirt extends Item {}
sig Slacks extends Item {}
sig Camera extends Item {}

sig Tanaka extends Person {}
sig Takeuchi extends Person {}
sig Ishida extends Person {}
sig Kasai extends Person {}
sig Aoyama extends Person {}

sig event: Person -> Event {}
sig item: Person -> Item {}

fact {
    Event = GraduationCeremony + TravelingAbroad + InitiationCeremony + FlowerViewing + Hiking
    Item = Shoes + Handkerchief + Shirt + Slacks + Camera
    Person = Tanaka + Takeuchi + Ishida + Kasai + Aoyama

    one GraduationCeremony
    one TravelingAbroad
    one InitiationCeremony
    one FlowerViewing
    one Hiking
    one Shoes
    one Handkerchief
    one Shirt
    one Slacks
    one Camera
    one Tanaka
    one Takeuchi
    one Ishida
    one Kasai
    one Aoyama

    all p: Person | #p.event = 1
    all p: Person | #p.item = 1
    all e: Event | #e.~event <= 1
    all i: Item | #i.~item <= 1

    Tanaka.item = Shirt
    Takeuchi.item = Slacks
    Takeuchi.event = FlowerViewing

    all p: Person | p.event = InitiationCeremony => p.item = Shoes

    Ishida.item != Shoes
    Ishida.event != InitiationCeremony
    Kasai.event != GraduationCeremony
    Tanaka.event != GraduationCeremony

    Aoyama.event != GraduationCeremony
    Aoyama.event != Hiking
    Aoyama.item != Shoes
    Aoyama.item != Camera
}