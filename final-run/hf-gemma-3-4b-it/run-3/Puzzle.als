```alloy
sig Event {
  kind: set(string)
}

sig Item {
  kind: set(string)
}

sig Person {
  name: string
  event: Event
  item: Item
}

relation Person_Event {
  person: Person
  event: Event
}

relation Person_Item {
  person: Person
  item: Item
}

Person.event = Person_Event.event
Person.item = Person_Item.item

sig GraduationCeremony extends Event {
  kind: "GraduationCeremony"
}

sig TravelingAbroad extends Event {
  kind: "TravelingAbroad"
}

sig InitiationCeremony extends Event {
  kind: "InitiationCeremony"
}

sig FlowerViewing extends Event {
  kind: "FlowerViewing"
}

sig Hiking extends Event {
  kind: "Hiking"
}

sig Shoes extends Item {
  kind: "Shoes"
}

sig Handkerchief extends Item {
  kind: "Handkerchief"
}

sig Shirt extends Item {
  kind: "Shirt"
}

sig Slacks extends Item {
  kind: "Slacks"
}

sig Camera extends Item {
  kind: "Camera"
}

sig Tanaka extends Person {
  name: "Tanaka"
  event: GraduationCeremony
  item: Shirt
}

sig Takeuchi extends Person {
  name: "Takeuchi"
  event: FlowerViewing
  item: Slacks
}

sig Ishida extends Person {
  name: "Ishida"
  event: InitiationCeremony
  item: Handkerchief
}

sig Kasai extends Person {
  name: "Kasai"
  event: TravelingAbroad
  item: Handkerchief
}

sig Aoyama extends Person {
  name: "Aoyama"
  event: Hiking
  item: Camera
}
```