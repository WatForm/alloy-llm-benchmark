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
  all l: Link | one (l.~public + l.~secret + l.~link)

  all m: StoredModel | some m.secret implies m in Secret
  all m: Secret | some m.secret implies some m.public
  all m: Secret | some m.public implies
    (some m.secret or some (m.^derivationOf).secret)

  no m: StoredModel | m in m.^derivationOf
  all m: StoredModel | no m.public implies lone m.~derivationOf
  all m: StoredModel | some (m.^derivationOf & Secret) implies m in Secret
  all m: Secret | (some m.public and no m.secret) implies
    no (m.*(~derivationOf)).secret

  all c: Command | one c.~command
  all m: StoredModel | (no m.public) iff (some m.command)

  all i: Instance | i.model = (i.instanceOf).~command
  all c: Command | lone c.~instanceOf
}