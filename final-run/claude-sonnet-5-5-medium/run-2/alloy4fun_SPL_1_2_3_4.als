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

fact LinkOwner {
  all l: Link | one o: Element | l in o.public or l in o.secret or l in o.link
}

fact SecretHasSecretLink {
  all s: StoredModel | some s.secret implies s in Secret
}

fact SecretWithSecretNeedsPublic {
  all s: Secret | some s.secret implies some s.public
}

fact SecretWithPublicReachesSecret {
  all s: Secret | some s.public implies (some s.secret or some (s.^derivationOf).secret)
}

fact Acyclic {
  no s: StoredModel | s in s.^derivationOf
}

fact NoPublicAtMostOneDerived {
  all s: StoredModel | no s.public implies lone derivationOf.s
}

fact DerivingSecretIsSecret {
  all s: StoredModel | some (s.^derivationOf & Secret) implies s in Secret
}

fact PublicNoSecretNoReaching {
  all s: Secret | (some s.public and no s.secret) implies no t: StoredModel | s in t.*derivationOf and some t.secret
}

fact CommandOfExactlyOne {
  all c: Command | one command.c
}

fact NoPublicIffCommand {
  all s: StoredModel | no s.public iff some s.command
}

fact InstanceModel {
  all i: Instance | i.model = {s: StoredModel | s.command = i.instanceOf}
}

fact CommandAtMostOneInstance {
  all c: Command | lone instanceOf.c
}