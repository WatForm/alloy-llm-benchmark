sig Host {}
sig Link {}

sig from: Link -> Host {}
sig to: Link -> Host {}

fact {
    all l: Link | some r: Link | r.from = l.to && r.to = l.from
}