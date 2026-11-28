sig StoredModel, Link, Command, Instance {}

sig Secret in StoredModel {}

sig StoredModel {
  derivationOf: lone StoredModel,
  public: lone Link,
  secret: lone Link,
  command: lone Command
}

sig Instance {
  instanceOf: one Command,
  model: set StoredModel,
  link: one Link
}

fact {
  all l: Link |
    one ((public + secret + link).l)

  all m: StoredModel |
    some m.secret implies m in Secret

  all s: Secret |
    some s.secret implies some s.public

  all s: Secret |
    some s.public implies
      (some s.secret or some (s.^derivationOf).secret)

  all m: StoredModel |
    m not in m.^derivationOf

  all m: StoredModel |
    no m.public implies lone derivationOf.m

  all m: StoredModel |
    some (m.^derivationOf & Secret) implies m in Secret

  all s: Secret |
    (some s.public and no s.secret) implies
      no ((s.*(~derivationOf)).secret)

  all c: Command |
    one command.c

  all m: StoredModel |
    (no m.public) iff (some m.command)

  all i: Instance |
    i.model = command.(i.instanceOf)

  all c: Command |
    lone instanceOf.c
}