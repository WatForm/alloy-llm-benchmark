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

fact {
  // Every Link has exactly one owner
  all l: Link | one (public.l + secret.l + link.l)

  // Every StoredModel with a secret Link is a Secret
  all m: StoredModel | some m.secret implies m in Secret

  // Every Secret with a secret Link must have a public Link
  all s: Secret | some s.secret implies some s.public

  // Every Secret with a public Link has a secret Link itself or reaches one via derivationOf steps
  all s: Secret | some s.public implies (some s.secret or some s.^derivationOf.secret)

  // derivationOf is acyclic
  no m: StoredModel | m in m.^derivationOf

  // A StoredModel without a public Link is the derivationOf at most one StoredModel
  all m: StoredModel | no m.public implies lone derivationOf.m

  // Anything that reaches a Secret via derivationOf is a Secret
  all m: StoredModel | some (m.^derivationOf & Secret) implies m in Secret

  // A Secret with public and no secret has no reflexive-transitive deriver with a secret
  all s: Secret | (some s.public and no s.secret) implies
    (no m: StoredModel | s in m.*derivationOf and some m.secret)

  // Every Command is the command of exactly one StoredModel
  all c: Command | one command.c

  // No public iff some command
  all m: StoredModel | no m.public iff some m.command

  // An Instance's model is exactly the StoredModels whose command is its instanceOf
  all i: Instance | i.model = command.(i.instanceOf)

  // Every Command has at most one Instance
  all c: Command | lone instanceOf.c
}