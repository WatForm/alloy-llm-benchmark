```alloy
signature Event = case GraduationCeremony, TravelingAbroad, InitiationCeremony, FlowerViewing, Hiking of event : Event end

signature Item = case Shoes, Handkerchief, Shirt, Slacks, Camera of item : Item end

signature Person = case Tanaka, Takeuchi, Ishida, Kasai, Aoyama of person : Person end

fact {
    all p : Person | some e : Event | p.event = e
    all p : Person | some i : Item | p.item = i
    all p1 : Person | all p2 : Person | p1 != p2 implies p1.event != p2.event
    all p1 : Person | all p2 : Person | p1 != p2 implies p1.item != p2.item
    p.item = "Shirt" | p = Tanaka
    p.item = "Slacks" | p = Takeuchi
    p.event = FlowerViewing | p = Takeuchi
    p.item = "Shoes" | p.event = InitiationCeremony
    p.item != "Shoes" | p = Ishida
    p.event != InitiationCeremony | p = Ishida
    p.event != GraduationCeremony | p = Kasai
    p.event != GraduationCeremony | p = Tanaka
    (p.event = GraduationCeremony or p.event = Hiking) implies not (p.item = "Shoes" or p.item = "Camera") | p = Aoyama
}
```