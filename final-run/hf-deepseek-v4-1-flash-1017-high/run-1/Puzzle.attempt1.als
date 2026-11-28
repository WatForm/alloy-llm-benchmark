abstract sig Event {}
one sig GraduationCeremony extends Event {}
one sig TravelingAbroad extends Event {}
one sig InitiationCeremony extends Event {}
one sig FlowerViewing extends Event {}
one sig Hiking extends Event {}

abstract sig Item {}
one sig Shoes extends Item {}
one sig Handkerchief extends Item {}
one sig Shirt extends Item {}
one sig Slacks extends Item {}
one sig Camera extends Item {}

abstract sig Person {
  event: Event,
  item: Item
}
one sig Tanaka extends Person {}
one sig Takeuchi extends Person {}
one sig Ishida extends Person {}
one sig Kasai extends Person {}
one sig Aoyama extends Person {}

fact noDistinctPersonSameEventOrItem {
  all p1, p2: Person |
    p1 != p2 implies (p1.event != p2.event and p1.item != p2.item)
}

fact tanakaItem {
  Tanaka.item = Shirt
}

fact takeuchiItem {
  Takeuchi.item = Slacks
}

fact takeuchiEvent {
  Takeuchi.event = FlowerViewing
}

fact initiationImpliesShoes {
  all p: Person |
    p.event = InitiationCeremony implies p.item = Shoes
}

fact ishidaItemNotShoes {
  Ishida.item != Shoes
}

fact ishidaEventNotInitiation {
  Ishida.event != InitiationCeremony
}

fact kasaiEventNotGraduation {
  Kasai.event != GraduationCeremony
}

fact tanakaEventNotGraduation {
  Tanaka.event != GraduationCeremony
}

fact aoyamaEventNotGraduationOrHiking {
  Aoyama.event != GraduationCeremony
  Aoyama.event != Hiking
}

fact aoyamaItemNotShoesOrCamera {
  Aoyama.item != Shoes
  Aoyama.item != Camera
}