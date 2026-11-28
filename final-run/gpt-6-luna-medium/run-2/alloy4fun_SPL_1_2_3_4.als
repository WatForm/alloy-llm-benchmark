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

fact Constraints {
  all l: Link |
    one ({ m: StoredModel | l in m.public + m.secret } +
         { i: Instance | l in i.link })

  all m: StoredModel |
    some m.secret implies m in Secret

  all s: Secret |
    some s.secret implies some s.public

  all s: Secret |
    some s.public implies some (s.*derivationOf).secret

  no m: StoredModel |
    m in m.^derivationOf

  all m: StoredModel |
    no m.public implies lone derivationOf.m

  all m: StoredModel |
    some (m.^derivationOf & Secret) implies m in Secret

  all s: Secret |
    some s.public and no s.secret implies
      no (s.*(~derivationOf)).secret

  all c: Command |
    one command.c

  all m: StoredModel |
    (no m.public) iff (some m.command)

  all i: Instance |
    i.model = { m: StoredModel | m.command = i.instanceOf }

  all c: Command |
    lone instanceOf.c
}