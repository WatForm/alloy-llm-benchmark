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
  all l: Link | one (l.~(public + secret + link))

  all m: StoredModel |
    some m.secret implies m in Secret

  all m: Secret |
    some m.secret implies some m.public

  all m: Secret |
    some m.public implies
      (some m.secret or some (m.^derivationOf).secret)

  no m: StoredModel | m in m.^derivationOf

  all m: StoredModel |
    no m.public implies lone m.derivationOf

  all m: StoredModel |
    some (m.^derivationOf & Secret) implies m in Secret

  all m: Secret |
    some m.public and no m.secret implies
      no ((m.*(~derivationOf)).secret)

  all c: Command | one command.c

  all m: StoredModel |
    (no m.public) iff (some m.command)

  all i: Instance |
    i.model = {m: StoredModel | m.command = i.instanceOf}

  all c: Command | lone instanceOf.c
}