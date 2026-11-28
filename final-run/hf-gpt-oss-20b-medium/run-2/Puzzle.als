sig Event {}

sig GraduationCeremony, TravelingAbroad, InitiationCeremony, FlowerViewing, Hiking extends Event {}

sig Item {}

sig Shoes, Handkerchief, Shirt, Slacks, Camera extends Item {}

sig Person {
    event: one Event,
    item: one Item
}

sig Tanaka, Takeuchi, Ishida, Kasai, Aoyama extends Person {}

fact {
    /* uniqueness */
    all p1, p2: Person | p1 != p2 implies p1.event != p2.event
    all p1, p2: Person | p1 != p2 implies p1.item != p2.item

    /* specific assignments */
    Tanaka.item = Shirt
    Takeuchi.item = Slacks
    Takeuchi.event = FlowerViewing

    /* rule */
    all p: Person | p.event = InitiationCeremony => p.item = Shoes

    /* additional constraints */
    Ishida.item != Shoes
    Ishida.event != InitiationCeremony
    Kasai.event != GraduationCeremony
    Tanaka.event != GraduationCeremony
    Aoyama.event != GraduationCeremony
    Aoyama.event != Hiking
    Aoyama.item != Shoes
    Aoyama.item != Camera
}