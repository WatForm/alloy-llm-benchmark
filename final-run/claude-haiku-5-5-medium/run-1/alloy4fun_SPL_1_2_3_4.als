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

fact LinkOwner {
  all l: Link | one (public + secret + link).l
}

fact SecretLinks {
  all s: StoredModel | some s.secret implies s in Secret
  all s: Secret | some s.secret implies some s.public
  all s: Secret | some s.public implies some s.*derivationOf.secret
}

fact DerivationAcyclic {
  no s: StoredModel | s in s.^derivationOf
}

fact DerivationStructure {
  all s: StoredModel | no s.public implies lone derivationOf.s
  all s: StoredModel | (some s.^derivationOf & Secret) implies s in Secret
  all s: Secret | (some s.public and no s.secret) implies no x: s.*(~derivationOf) | some x.secret
}

fact CommandStructure {
  all c: Command | one command.c
  all s: StoredModel | (no s.public) iff (some s.command)
  all i: Instance | i.model = command.(i.instanceOf)
  all c: Command | lone instanceOf.c
}