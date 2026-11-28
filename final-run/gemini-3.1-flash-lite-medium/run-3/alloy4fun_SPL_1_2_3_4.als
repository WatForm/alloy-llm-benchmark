abstract sig Element {}

sig StoredModel extends Element {
  derivationOf: lone StoredModel,
  public: lone Link,
  secret: lone Link,
  command: lone Command
}

sig Link extends Element {}

sig Command extends Element {}

sig Instance extends Element {
  instanceOf: one Command,
  model: set StoredModel,
  link: one Link
}

sig Secret extends StoredModel {}

fact {
  all s: StoredModel | s not in s.^derivationOf
}

fact {
  all l: Link | one e: Element | l = e.public or l = e.secret or l = e.link
}

fact {
  all s: StoredModel | some s.secret => s in Secret
}

fact {
  all s: Secret | some s.secret => some s.public
}

fact {
  all s: Secret | some s.public => (some s.secret or some (s.^derivationOf & {x: StoredModel | some x.secret}))
}

fact {
  all s: StoredModel | no s.public => lone s.~derivationOf
}

fact {
  all s: StoredModel | (some (s.^derivationOf & Secret)) => s in Secret
}

fact {
  all s: Secret | (some s.public and no s.secret) => no s2: StoredModel | s in s2.*derivationOf and some s2.secret
}

fact {
  all c: Command | one s: StoredModel | s.command = c
}

fact {
  all s: StoredModel | (no s.public) <=> (some s.command)
}

fact {
  all i: Instance | i.model = {s: StoredModel | s.command = i.instanceOf}
}

fact {
  all c: Command | lone i: Instance | i.instanceOf = c
}