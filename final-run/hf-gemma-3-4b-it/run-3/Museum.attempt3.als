```alloy
sig Picture {
  loaned : set Picture
  onDisplay : set Museum
  permanent : set Museum
}

sig Client {
  desires : set Picture
  loaned : set Picture
}

sig Museum {
  permanent : set Picture
  onDisplay : set Picture
}

relation loaned {
  Client, Picture
}

relation desires {
  Client, Picture
}

relation onDisplay {
  Museum, Picture
}

relation permanent {
  Museum, Picture
}

fact {
  all c: Client | some p: Picture | p in c.desires
  all c: Client | some p: Picture | p in c.loaned
  all p: Picture | p in some m: Museum | p in m.permanent
  all p: Picture | p in some m: Museum | p in m.onDisplay
  all p: Picture | p in some c: Client | p in c.loaned and p in c.desires
  all p: Picture | p in some m: Museum | not (p in m.onDisplay and p in m.permanent)
  all p: Picture | not (p in some c: Client | p in c.loaned and p in some m: Museum | p in m.onDisplay)
  all c1: Client, c2: Client | c1 != c2 | not (some p: Picture | p in c1.loaned and p in c2.loaned)
  all c: Client | c.desires != some m: Museum | m.permanent
}
```