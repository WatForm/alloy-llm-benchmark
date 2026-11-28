sig Event {}  
one sig GraduationCeremony extends Event {}  
one sig TravelingAbroad extends Event {}  
one sig InitiationCeremony extends Event {}  
one sig FlowerViewing extends Event {}  
one sig Hiking extends Event {}  

sig Item {}  
one sig Shoes extends Item {}  
one sig Handkerchief extends Item {}  
one sig Shirt extends Item {}  
one sig Slacks extends Item {}  
one sig Camera extends Item {}  

sig Person {  
    event: one Event,  
    item: one Item  
}  

fact disjointPersons {  
    all p1, p2: Person | p1 != p2 implies p1.event != p2.event  
    all p1, p2: Person | p1 != p2 implies p1.item != p2.item  
}  

fact specificRelations {  
    Tanaka: Person | Tanaka.item = Shirt  
    Takeuchi: Person | Takeuchi.item = Slacks  
    Takeuchi.event = FlowerViewing  

    Ishida: Person | Ishida.item != Shoes  
    Ishida.event != InitiationCeremony  

    Kasai: Person | Kasai.event != GraduationCeremony  

    Tanaka.event != GraduationCeremony  

    Aoyama: Person | Aoyama.event != GraduationCeremony  
    Aoyama.event != Hiking  
    Aoyama.item != Shoes  
    Aoyama.item != Camera  

    Ishida.event != InitiationCeremony implies Ishida.item = Shoes  
}