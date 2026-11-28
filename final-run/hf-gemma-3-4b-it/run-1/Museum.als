```alloy
sig Picture {
    onDisplay : set Museum
    loaned : set Client
}

sig Client {
    desires : set Picture
}

sig Museum {
    permanent : set Picture
    onDisplay : set Picture
}

relation loaned_to {
    Client -> Picture
}

relation desires_picture {
    Client -> Picture
}

fact {
    all Picture : Picture | ( Picture in ( select Picture p | Picture_loaned_by_Client(client, p) for all client in Client) or Picture in ( select Picture p | Picture_in_museum_onDisplay(p, museum) for all museum in Museum))
}

fact {
    all Client : Client | Client.desires != ( select Picture p | Picture_in_museum_permanent(p, museum) for all museum in Museum)
}

fact {
    all Client1 : Client, Client2 : Client | Client1 != Client2 | not (Client1 in Picture_loaned_to(Client1, Client2) and Client2 in Picture_loaned_to(Client1, Client2))
}

fact {
    all Picture : Picture | ( Picture in ( select Picture p | Picture_loaned_by_Client(client, p) for all client in Client) or Picture in ( select Picture p | Picture_in_museum_onDisplay(p, museum) for all museum in Museum))
}
```