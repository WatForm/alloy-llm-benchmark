sig StoredModel {
  derivationOf: lone StoredModel,
  public: lone Link,
  secret: lone Link,
  command: lone Command
}

sig Link {}

sig Command {}

sig Instance {
  instanceOf: one Command,
  model: set StoredModel,
  link: one Link
}

sig Secret in StoredModel {}

fact ownerConstraint {
  all l: Link | one (public.l + secret.l + link.l)
}

fact secretModelsAreSecret {
  all m: StoredModel | some m.secret implies m in Secret
}

fact secretRequiresPublic {
  all s: Secret | some s.secret implies some s.public
}

fact secretReachesSecretLink {
  all s: Secret | some s.public implies some m: s.*derivationOf | some m.secret
}

fact noCycles {
  no m: StoredModel | m in m.^derivationOf
}

fact atMostOneDerivation {
  all m: StoredModel | no m.public implies lone m.~derivationOf
}

fact reachingSecretIsSecret {
  all m: StoredModel | some m.^derivationOf & Secret implies m in Secret
}

fact noSecretAbove {
  all s: Secret | (some s.public and no s.secret) implies
    no m: s.*~derivationOf | some m.secret
}

fact commandHasOneModel {
  all c: Command | one command.c
}

fact publicIffCommand {
  all m: StoredModel | no m.public iff some m.command
}

fact modelMatchesCommand {
  all i: Instance | i.model = i.instanceOf.~command
}

fact atMostOneInstancePerCommand {
  all c: Command | lone instanceOf.c
}