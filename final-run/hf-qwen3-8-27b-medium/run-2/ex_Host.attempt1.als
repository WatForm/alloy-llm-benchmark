sig Host {}
sig Link {}

fun from: Link -> one Host
fun to: Link -> one Host

fact hasReverse: all l: Link | some r: Link | r.from = l.to && r.to = l.from