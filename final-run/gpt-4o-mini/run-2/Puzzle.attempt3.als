sig Event { }
one sig GraduationCeremony extends Event { }
one sig TravelingAbroad extends Event { }
one sig InitiationCeremony extends Event { }
one sig FlowerViewing extends Event { }
one sig Hiking extends Event { }

sig Item { }
one sig Shoes extends Item { }
one sig Handkerchief extends Item { }
one sig Shirt extends Item { }
one sig Slacks extends Item { }
one sig Camera extends Item { }

sig Person {
    event: one Event,
    item: one Item 
}

// Constraints
fact {
    // No distinct Person have the same event
    all p1, p2: Person | p1 != p2 implies p1.event != p2.event

    // No distinct Person have the same item
    all p1, p2: Person | p1 != p2 implies p1.item != p2.item
    
    // Specific associations
    Tanaka: Person => Tanaka.item = Shirt
    Takeuchi: Person => Takeuchi.item = Slacks
    Takeuchi: Person => Takeuchi.event = FlowerViewing
    
    // Conditional association
    all p: Person | p.event = InitiationCeremony implies p.item = Shoes
    
    // Additional constraints
    Ishida: Person => Ishida.item != Shoes
    Ishida: Person => Ishida.event != InitiationCeremony
    Kasai: Person => Kasai.event != GraduationCeremony
    Tanaka: Person => Tanaka.event != GraduationCeremony
    Aoyama: Person => Aoyama.event != GraduationCeremony and Aoyama.event != Hiking
    Aoyama: Person => Aoyama.item != Shoes and Aoyama.item != Camera
}