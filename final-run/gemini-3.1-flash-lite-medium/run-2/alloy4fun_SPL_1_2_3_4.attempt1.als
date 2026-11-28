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

sig Secret in StoredModel {}

fact {
  all l: Link | one o: (StoredModel + Instance) | l = o.public or l = o.secret or l = o.link
  all s: StoredModel | some s.secret => s in Secret
  all s: Secret | some s.secret => some s.public
  all s: Secret | some s.public => (some s.secret or some (s.^(derivationOf)).secret)
  all s: StoredModel | s not in s.^(derivationOf)
  all s: StoredModel | no s.public => #{x: StoredModel | x.derivationOf = s} <= 1
  all s: StoredModel | (some (s.^(derivationOf) & Secret)) => s in Secret
  all s: Secret | (some s.public and no s.secret) => no x: StoredModel | (s in x.*derivationOf and some x.secret)
  all c: Command | one s: StoredModel | s.command = c
  all s: StoredModel | (no s.public) <=> (some s.command)
  all i: Instance | i.model = {s: StoredModel | s.command = i.instanceOf}
  all c: Command | lone i: Instance | i.instanceOf = c
}