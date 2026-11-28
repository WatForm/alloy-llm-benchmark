sig StoredModel {
  derivationOf: lone StoredModel
  public: lone Link
  secret: lone Link
  command: lone Command
}

sig Link {}

sig Command {}

sig Instance {
  instanceOf: one Command
  model: set StoredModel
  link: one Link
}

sig Secret extends StoredModel {}

fact {
  all l: Link | one e: (StoredModel + Instance) | l = e.public or l = e.secret or l = e.link
}

fact {
  all sm: StoredModel | sm.secret != none implies sm in Secret
}

fact {
  all s: Secret | s.secret != none implies s.public != none
}

fact {
  all s: Secret | s.public != none implies (s.secret != none or some t: s.^derivationOf | t.secret != none)
}

fact {
  all sm: StoredModel | sm not in sm.^derivationOf
}

fact {
  all sm: StoredModel | sm.public == none implies
    # { sm2: StoredModel | sm2.derivationOf = sm } <= 1
}

fact {
  all sm: StoredModel | (some t: sm.^derivationOf | t in Secret) implies sm in Secret
}

fact {
  all s: Secret | s.public != none and s.secret == none implies
    no sm: s.*derivationOf | sm.secret != none
}

fact {
  all c: Command | one sm: StoredModel | sm.command = c
}

fact {
  all sm: StoredModel | (sm.public == none) iff (sm.command != none)
}

fact {
  all i: Instance | i.model = { sm: StoredModel | sm.command = i.instanceOf }
}

fact {
  all c: Command | # { i: Instance | i.instanceOf = c } <= 1
}