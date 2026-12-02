```alloy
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
  disj[StoredModel, Link, Command, Instance]
}

fact Model {
  // Every Link has exactly one owner
  all l: Link | one (public + secret + link).l

  // Every StoredModel with a secret Link is a Secret
  all s: StoredModel | some s.secret => s in Secret

  // Every Secret with a secret Link must have a public Link
  all s: Secret | some s.secret => some s.public

  // Every Secret with a public Link must reach a secret Link (zero or more derivationOf steps)
  all s: Secret | some s.public => some s.*derivationOf.secret

  // No StoredModel is reachable from itself by one or more derivationOf steps
  no s: StoredModel | s in s.^derivationOf

  // StoredModel with no public Link is the derivationOf at most one StoredModel
  all s: StoredModel | no s.public => lone derivationOf.s

  // Every StoredModel that reaches a Secret by one or more derivationOf steps is a Secret
  all s: StoredModel | some (s.^derivationOf & Secret) => s in Secret

  // Secret with public and no secret: no StoredModel reaching it (zero or more steps) has a secret value
  all s: Secret | (some s.public and no s.secret) =>
    no t: StoredModel | s in t.*derivationOf and some t.secret

  // Every Command is the command of exactly one StoredModel
  all c: Command | one command.c

  // StoredModel has no public value iff it has some command
  all s: StoredModel | (no s.public) <=> (some s.command)

  // Instance model set equals StoredModels whose command is the instanceOf value
  all i: Instance | i.model = command.(i.instanceOf)

  // Every Command has at most one Instance that is its instanceOf
  all c: Command | lone instanceOf.c
}
```