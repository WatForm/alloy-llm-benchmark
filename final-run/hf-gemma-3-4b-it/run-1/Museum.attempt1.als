sig Picture {
    permanent : set Picture
    onDisplay : set Museum
    loaned : set Client
}

sig Client {
    desires : set Picture
    loaned : set Picture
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

relation onDisplay_in {
    Museum -> Picture
}

def onDisplay_in_museum(museum : Museum, picture : Picture) {
    picture in museum.onDisplay
}

def permanent_in_museum(museum : Museum, picture : Picture) {
    picture in museum.permanent
}

def picture_loaned_by_client(client : Client, picture : Picture) {
    client in picture.loaned
}

def picture_desired_by_client(client : Client, picture : Picture) {
    client in picture.desires
}

def picture_in_museum_permanent(picture : Picture, museum : Museum) {
    permanent_in_museum(museum, picture)
}

def picture_in_museum_onDisplay(picture : Picture, museum : Museum) {
    onDisplay_in_museum(museum, picture)
}

def picture_in_client_desires(picture : Picture, client : Client) {
    picture_desired_by_client(client, picture)
}

def picture_in_client_loaned(picture : Picture, client : Client) {
    picture_loaned_by_client(client, picture)
}

fact {
    all picture: Picture | (onDisplay_in(museum, picture) or picture_loaned_by_client(client, picture))
}

fact {
    all museum: Museum | if permanent_in_museum(museum, picture) then onDisplay_in_museum(museum, picture) else true endif
}

fact {
    all picture: Picture | not (onDisplay_in_museum(museum, picture) and picture_loaned_by_client(client, picture))
}

fact {
    all client: Client | not (picture_in_client_desires(picture, client) and picture_in_client_loaned(picture, client))
}

fact {
    all picture: Picture | if picture_in_client_desires(picture, client) then picture_loaned_by_client(client, picture) else true endif
}

fact {
    all client1: Client, client2: Client | client1 != client2 | not (picture_in_client_loaned(picture, client1) and picture_in_client_loaned(picture, client2))
}

assert {
    all picture: Picture | (picture in ( (select p in Picture | picture_loaned_by_client(client, p) for all client in Client) or (select p in Picture | picture_in_museum_onDisplay(p, museum) for all museum in Museum)))
}

assert {
    all client: Client | client.desires != (select p in Picture | picture_in_museum_permanent(p, museum) for all museum in Museum)
}