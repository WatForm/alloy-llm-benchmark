sig StoredModel {
  derivationOf: lone StoredModel;
  publicLink: lone Link;
  secret: lone Link;
  command: lone Command;
}

sig Link {}
sig Command {}

sig Instance {
  instanceOf: one Command;
  model: set StoredModel;
  link: one Link;
}

sig Secret extends StoredModel {}

fact owner {
  all l: Link | one e: (StoredModel + Instance) |
    (e in StoredModel and (l = e.publicLink or l = e.secret)) or
    (e in Instance and l = e.link)
}

fact secretSubset {
  all sm: StoredModel | sm.secret != none implies sm in Secret
}

fact secretHasPublic {
  all s: Secret | s.secret != none implies s.publicLink != none
}

fact publicImpliesReachSecretOrDerive {
  all s: Secret | s.publicLink != none implies
    (s.secret != none or some t: s.^derivationOf | t.secret != none)
}

fact noSelfReach {
  all sm: StoredModel | sm not in sm.^derivationOf
}

fact derivationLimit {
  all sm: StoredModel | sm.publicLink == none implies
    (# { sm2: StoredModel | sm2.derivationOf = sm } <= 1)
}

fact reachSecretIsSecret {
  all sm: StoredModel | (some t: sm.^derivationOf | t in Secret) implies sm in Secret
}

fact noDeriveSecretIfPublicOnly {
  all s: Secret | s.publicLink != none and s.secret == none implies
    no sm: s.*derivationOf | sm.secret != none
}

fact commandIsOwner {
  all c: Command | one sm: StoredModel | sm.command = c
}

fact noPublicIffHasCommand {
  all sm: StoredModel | (sm.publicLink == none) <=> (sm.command != none)
}

fact instanceModel {
  all i: Instance | i.model = { sm: StoredModel | sm.command = i.instanceOf }
}

fact instanceSingle {
  all c: Command | # { i: Instance | i.instanceOf = c } <= 1
}