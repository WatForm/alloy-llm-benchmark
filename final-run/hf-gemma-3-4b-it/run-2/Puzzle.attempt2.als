```alloy
sig Event {
    e : from Item
}

sig Item {
    i : from Event
}

sig Person {
    p : from Event
}

relation Attends {
    p : Person,
    e : Event,
    i : Item
}

local function event_type(p : Person) : Item {
    case p of
        p1 : Tanaka | p2 : Takeuchi | p3 : Ishida | p4 : Kasai | p5 : Aoyama =>
            if p1.event == "GraduationCeremony" then "Shoes"
            else if p1.event == "TravelingAbroad" then "Shirt"
            else if p1.event == "InitiationCeremony" then "Shoes"
            else if p1.event == "FlowerViewing" then "Slacks"
            else if p1.event == "Hiking" then "Camera"
            else "Shoes"
        else
            "Shoes"
    end
}

local function item_type(p : Person) : Item {
    case p of
        p1 : Tanaka | p2 : Takeuchi | p3 : Ishida | p4 : Kasai | p5 : Aoyama =>
            if p2.event == "FlowerViewing" then "Slacks"
            else "Shoes"
        else
            "Shoes"
    end
}

partial Person {
    this.p : Event
}

Person |-> Event
Person |-> Item

instance {
    "Tanaka".p = "GraduationCeremony"
    "Takeuchi".p = "FlowerViewing"
    "Takeuchi".item = "Slacks"
    "Ishida".item = "Shoes"
    "Ishida".event = "InitiationCeremony"
    "Kasai".event = "GraduationCeremony"
    "Aoyama".event = "Hiking"
    "Aoyama".item = "Camera"
}
```