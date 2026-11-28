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
  (all disj p, q: Person | p.event != q.event)
  and (all disj p, q: Person | p.item != q.item)
  and (Tanaka.item = Shirt)
  and (Takeuchi.item = Slacks)
  and (Takeuchi.event = FlowerViewing)
  and (all p: Person | p.event = InitiationCeremony implies p.item = Shoes)
  and (Ishida.item != Shoes)
  and (Ishida.event != InitiationCeremony)
  and (Kasai.event != GraduationCeremony)
  and (Tanaka.event != GraduationCeremony)
  and (Aoyama.event != GraduationCeremony)
  and (Aoyama.event != Hiking)
  and (Aoyama.item != Shoes)
  and (Aoyama.item != Camera)
}