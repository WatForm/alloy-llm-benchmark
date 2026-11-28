abstract sig Event {}
one sig GraduationCeremony, TravelingAbroad, InitiationCeremony, FlowerViewing, Hiking extends Event {}

abstract sig Item {}
one sig Shoes, Handkerchief, Shirt, Slacks, Camera extends Item {}

abstract sig Person {}
one sig Tanaka, Takeuchi, Ishida, Kasai, Aoyama extends Person {}

sig Person {
  event: one Event,
  item: one Item
}

fact noEventSharing {
  all disj p1, p2: Person | p1.event != p2.event
}

fact noItemSharing {
  all disj p1, p2: Person | p1.item != p2.item
}

fact constraints {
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