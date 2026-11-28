sig StoredModel {
  derivationOf : lone StoredModel,
  public : lone Link,
  secret : lone Link,
  command : lone Command
}

sig Link {}

sig Command {}

sig Instance {
  instanceOf : one Command,
  model : set StoredModel,
  link : one Link
}

sig Secret in StoredModel {}

fact {
  // Every Link has exactly one owner, related through public, secret, or link
  all l : Link | one (public.l + secret.l + link.l)

  // Every StoredModel that has a secret Link is a Secret
  all m : StoredModel | some m.secret implies m in Secret

  // Every Secret that has a secret Link must have a public Link
  all s : Secret | some s.secret implies some s.public

  // Every Secret that has a public Link must reach a secret Link
  // directly or via one or more derivationOf steps
  all s : Secret | some s.public implies
    (some s.secret or some s.^derivationOf.secret)

  // No StoredModel is reachable from itself via derivationOf
  all m : StoredModel | m not in m.^derivationOf

  // Every StoredModel with no public Link is the derivationOf
  // of at most one StoredModel
  all m : StoredModel | no m.public implies lone m.~derivationOf

  // Every StoredModel that can reach a Secret via derivationOf is a Secret
  all m : StoredModel | some (m.^derivationOf & Secret) implies m in Secret

  // If a Secret has a public value and no secret value, then no StoredModel
  // that can reach it via zero or more derivationOf steps has a secret value
  all s : Secret | (some s.public and no s.secret) implies
    (no m : StoredModel | s in m.*derivationOf and some m.secret)

  // Every Command is the command of exactly one StoredModel
  all c : Command | one {m : StoredModel | m.command = c}

  // A StoredModel has no public value iff it has some command
  all m : StoredModel | no m.public iff some m.command

  // For every Instance, its model set is exactly the set of StoredModels
  // whose command value is the instanceOf value of the Instance
  all i : Instance | i.model = {m : StoredModel | m.command = i.instanceOf}

  // Every Command has at most one Instance that is the instanceOf of it
  all c : Command | lone {i : Instance | i.instanceOf = c}
}