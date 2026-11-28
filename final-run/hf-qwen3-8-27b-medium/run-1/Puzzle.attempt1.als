sig Event {
    GraduationCeremony, TravelingAbroad, InitiationCeremony, FlowerViewing, Hiking
}

sig Item {
    Shoes, Handkerchief, Shirt, Slacks, Camera
}

sig Person {
    Tanaka, Takeuchi, Ishida, Kasai, Aoyama
}

sig event: Person -> Event {}
sig item: Person -> Item {}

fact {
    #event = #Person
    #item = #Person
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