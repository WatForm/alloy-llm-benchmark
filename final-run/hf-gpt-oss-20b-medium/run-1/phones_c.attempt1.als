sig Phone {
  requests: set Phone,
  connects: lone Phone,
  forwards: lone Phone
}

fact {
  all q: Phone | #(p: Phone | connects[p] = q) <= 1

  all p, q: Phone |
    connects[p] = q implies
      some r: requests[p] | q in r.forwards* && no forwards[q]
}