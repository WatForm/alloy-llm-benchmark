sig List {}
sig Node {}

header: List -> lone Node
link: Node -> lone Node

fact {
  all l: List | (no l.header) or (some n: l.header.*link | no n.link)
}