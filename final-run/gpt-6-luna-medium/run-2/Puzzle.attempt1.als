abstract sig Event {}
abstract sig Item {}
abstract sig Person {}

one sig GraduationCeremony, TravelingAbroad, InitiationCeremony, FlowerViewing, Hiking extends Event {}
one sig Shoes, Handkerchief, Shirt, Slacks, Camera extends Item {}
one sig Tanaka, Takeuchi, Ishida, Kasai, Aoyama extends Person {
  event: one Event,
  item: one Item
}

fact {
  no (Event & Item)
  no (Event & Person)
  no (Item & Person)

  all disj p, q: Person | p.event != q.event
  all disj p, q: Person | p.item != q.item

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