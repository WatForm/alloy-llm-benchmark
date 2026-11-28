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

fact {
  // Every Link has exactly one owner
  all l: Link | one (public + secret + link).l

  // Every StoredModel that has a secret Link is a Secret
  all m: StoredModel | some m.secret implies m in Secret

  // Every Secret that has a secret Link must have a public Link
  all s: Secret | some s.secret implies some s.public

  // Every Secret that has a public Link must have a secret Link or reach one via derivationOf
  all s: Secret | some s.public implies (some s.secret or some s.^derivationOf.secret)

  // derivationOf is acyclic
  no m: StoredModel | m in m.^derivationOf

  // A StoredModel without a public Link is the derivationOf at most one StoredModel
  all m: StoredModel | no m.public implies lone derivationOf.m

  // Every StoredModel that can reach a Secret via derivationOf is a Secret
  all m: StoredModel | some (m.^derivationOf & Secret) implies m in Secret

  // A Secret with public and no secret has no model reaching it that has a secret
  all s: Secret | (some s.public and no s.secret) implies
    no m: StoredModel | s in m.*derivationOf and some m.secret

  // Every Command is the command of exactly one StoredModel
  all c: Command | one command.c

  // No public value iff some command
  all m: StoredModel | no m.public iff some m.command

  // An Instance's model set is exactly the StoredModels whose command is its instanceOf
  all i: Instance | i.model = command.(i.instanceOf)

  // Every Command has at most one Instance
  all c: Command | lone instanceOf.c
}