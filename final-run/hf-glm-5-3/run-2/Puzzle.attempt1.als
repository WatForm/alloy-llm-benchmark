abstract sig Event {}
abstract sig Item {}
abstract sig Person {}

one sig GraduationCeremony, TravelingAbroad, InitiationCeremony, FlowerViewing, Hiking extends Event {}

one sig Shoes, Handkerchief, Shirt, Slacks, Camera extends Item {}

one sig Tanaka, Takeuchi, Ishida, Kasai, Aoyama extends Person {}

sig Person {
  event : one Event,
  item : one Item
}

fact noDuplicateEvents {
  all disj p1, p2 : Person | p1.event != p2.event
}

fact noDuplicateItems {
  all disj p1, p2 : Person | p1.item != p2.item
}

fact {
  Tanaka.item = Shirt
}

fact {
  Takeuchi.item = Slacks
}

fact {
  Takeuchi.event = FlowerViewing
}

fact {
  all p : Person | p.event = InitiationCeremony implies p.item = Shoes
}

fact {
  Ishida.item != Shoes
}

fact {
  Ishida.event != InitiationCeremony
}

fact {
  Kasai.event != GraduationCeremony
}

fact {
  Tanaka.event != GraduationCeremony
}

fact {
  Aoyama.event != GraduationCeremony
  Aoyama.event != Hiking
}

fact {
  Aoyama.item != Shoes
  Aoyama.item != Camera
}