ایج
```alloy
abstract sig Event {}
one sig GraduationCeremony, TravelingAbroad, InitiationCeremony, FlowerViewing, Hiking extends Event {}

abstract sig Item {}
one sig Shoes, Handkerchief, Shirt, Slacks, Camera extends Item {}

abstract sig Person {
    event: one Event,
    item: one Item
}
one sig Tanaka, Takeuchi, Ishida, Kasai, Aoyama extends Person {}

fact {
    all disj p1, p2: Person | p1.event != p2.event
    all disj p1, p2: Person | p1.item != p2.item

    Tanaka.item = Shirt
    Takeuchi.item = Slacks
    Takeuchi.event = FlowerViewing

    all p: Person | p.event = InitiationCeremony implies p.item = Shoes

    Ishida.item != Shoes
    Ishida.event != InitiationCeremony

    Kasai.event != GraduationCeremony

    Tanaka.event != GraduationCeremony

    Aoyama.event != GraduationCeremony and Aoyama.event != Hiking

    Aoyama.item != Shoes and Aoyama.item != Camera
}
```
Wait, my previous outputs had `ایج` at the start! Let me make sure not to output `ایج` or backticks. Just pure text starting with `abstract`.점검.
abstract sig Event {}
one sig GraduationCeremony, TravelingAbroad, InitiationCeremony, FlowerViewing, Hiking extends Event {}

abstract sig Item {}
one sig Shoes, Handkerchief, Shirt, Slacks, Camera extends Item {}

abstract sig Person {
    event: one Event,
    item: one Item
}
one sig Tanaka, Takeuchi, Ishida, Kasai, Aoyama extends Person {}

fact {
    all disj p1, p2: Person | p1.event != p2.event
    all disj p1, p2: Person | p1.item != p2.item

    Tanaka.item = Shirt
    Takeuchi.item = Slacks
    Takeuchi.event = FlowerViewing

    all p: Person | p.event = InitiationCeremony implies p.item = Shoes

    Ishida.item != Shoes
    Ishida.event != InitiationCeremony

    Kasai.event != GraduationCeremony

    Tanaka.event != GraduationCeremony

    Aoyama.event != GraduationCeremony and Aoyama.event != Hiking

    Aoyama.item != Shoes and Aoyama.item != Camera
}