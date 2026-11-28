abstract sig Node {}

sig Host {}

sig Link {
    from: one Host,
    to: one Host
}

fun reverse[l: Link]: set Link {
    { r: Link | r.from = l.to and r.to = l.from }
}

fact ReverseClosed {
    all l: Link | some reverse[l]
}