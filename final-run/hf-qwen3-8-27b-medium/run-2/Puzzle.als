sig Event {}
sig Item {}
sig Person {
    event: Event,
    item: Item
}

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

fact {
    Event = GraduationCeremony + TravelingAbroad + InitiationCeremony + FlowerViewing + Hiking
    Item = Shoes + Handkerchief + Shirt + Slacks + Camera
    Person = Tanaka + Takeuchi + Ishida + Kasai + Aoyama
    #GraduationCeremony = 1
    #TravelingAbroad = 1
    #InitiationCeremony = 1
    #FlowerViewing = 1
    #Hiking = 1
    #Shoes = 1
    #Handkerchief = 1
    #Shirt = 1
    #Slacks = 1
    #Camera = 1
    #Tanaka = 1
    #Takeuchi = 1
    #Ishida = 1
    #Kasai = 1
    #Aoyama = 1
    all p: Person | one p.event
    all p: Person | one p.item
    no p1, p2: Person | p1 != p2 && p1.event = p2.event
    no p1, p2: Person | p1 != p2 && p1.item = p2.item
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