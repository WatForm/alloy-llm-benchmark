sig Picture {}

sig Client {
    loaned: Picture,
    desires: Picture
}

sig Museum {
    permanent: Picture,
    onDisplay: Picture
}

fact { #Picture >= 1 }
fact { #Client >= 1 }
fact { #Museum = 1 }
fact { Picture = Museum.onDisplay + Client.loaned }
fact { Museum.permanent subset Museum.onDisplay }
fact { Museum.onDisplay & Client.loaned = none }
fact { all c: Client | c.desires != Museum.permanent }
fact { all c: Client | c.desires & c.loaned = none }
fact { Client.desires subset Client.loaned }
fact { all c1, c2: Client | c1 != c2 implies c1.loaned & c2.loaned = none }