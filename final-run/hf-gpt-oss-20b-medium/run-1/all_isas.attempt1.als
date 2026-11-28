sig E {}
sig C {}

genls: C -> C
isas: E -> C
all_isas_attr: E -> C

fact {
  all c: C | #(c.~genls) <= 1
  #( {c: C | no c.~genls} ) <= 1
  no c: C | c in c.genls+

  all e: E | some e.isas

  all e: E | e.all_isas_attr = e.isas . genls*

  all e: E |
    all c1, c2: e.isas | c1 != c2 implies
      (c1 !in c2.genls*) && (c2 !in c1.genls*)
}