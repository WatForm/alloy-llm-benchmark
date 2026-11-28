sig StoredModel {
  derivationOf: lone StoredModel,
  public: lone Link,
  secret: lone Link,
  command: lone Command
}

sig Secret in StoredModel {}

sig Link {}

sig Command {}

sig Instance {
  instanceOf: one Command,
  model: set StoredModel,
  link: one Link
}

fact LinkOwner {
  all l: Link | one (public + secret + link).l
}

fact SecretLinkImpliesSecret {
  all s: StoredModel | some s.secret implies s in Secret
}

fact SecretWithSecretHasPublic {
  all s: Secret | some s.secret implies some s.public
}

fact SecretWithPublicReachesSecret {
  all s: Secret | some s.public implies (some s.secret or some s.^derivationOf.secret)
}

fact NoCycles {
  no s: StoredModel | s in s.^derivationOf
}

fact NoPublicLoneDerivation {
  all s: StoredModel | no s.public implies lone derivationOf.s
}

fact DerivedFromSecretIsSecret {
  all s: StoredModel | some (s.^derivationOf & Secret) implies s in Secret
}

fact PublicOnlySecretNoSecretAncestor {
  all s: Secret | (some s.public and no s.secret) implies
    (no m: StoredModel | s in m.*derivationOf and some m.secret)
}

fact CommandOwnedOnce {
  all c: Command | one command.c
}

fact NoPublicIffCommand {
  all s: StoredModel | no s.public iff some s.command
}

fact InstanceModel {
  all i: Instance | i.model = command.(i.instanceOf)
}

fact LoneInstancePerCommand {
  all c: Command | lone instanceOf.c
}