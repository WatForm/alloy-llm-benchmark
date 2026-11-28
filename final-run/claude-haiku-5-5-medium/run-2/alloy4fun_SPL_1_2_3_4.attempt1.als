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

fact Disjointness {
  no StoredModel & Link
  no StoredModel & Command
  no StoredModel & Instance
  no Link & Command
  no Link & Instance
  no Command & Instance
}

fact ModelConstraints {
  all l: Link | one (public + secret + link).l
  all s: StoredModel | some s.secret implies s in Secret
  all s: Secret | some s.secret implies some s.public
  all s: Secret | some s.public implies some (s.*derivationOf).secret
  no s: StoredModel | s in s.^derivationOf
  all s: StoredModel | no s.public implies lone derivationOf.s
  all s: StoredModel | (some (s.^derivationOf & Secret)) implies s in Secret
  all s: Secret | (some s.public and no s.secret) implies
    no t: StoredModel | s in t.*derivationOf and some t.secret
  all c: Command | one command.c
  all s: StoredModel | (no s.public) iff (some s.command)
  all i: Instance | i.model = command.(i.instanceOf)
  all c: Command | lone instanceOf.c
}