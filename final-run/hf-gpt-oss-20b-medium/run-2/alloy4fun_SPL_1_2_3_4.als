sig Link {}
sig Command {}
sig StoredModel {
  derivationOf: lone StoredModel,
  public: lone Link,
  secret: lone Link,
  command: lone Command
}
sig Secret extends StoredModel {}
sig Instance {
  instanceOf: one Command,
  model: set StoredModel,
  link: one Link
}

fact OneOwnerPerLink {
  all l: Link |
    #( { sm: StoredModel | sm.public = l } +
       { sm: StoredModel | sm.secret = l } +
       { i: Instance | i.link = l } ) = 1
}

fact NoPublic_iff_Command {
  all sm: StoredModel | sm.public = none <=> sm.command != none
}

fact SecretFromSecretLink {
  all sm: StoredModel | sm.secret != none => sm in Secret
}

fact SecretHasPublicIfHasSecretLink {
  all s: Secret | s.secret != none => s.public != none
}

fact SecretReachSecretLink {
  all s: Secret | s.public != none =>
    s.secret != none or some t: s.derivationOf^+ | t.secret != none
}

fact NoSelfReachable {
  all sm: StoredModel | sm not in sm.derivationOf^+
}

fact AtMostOneDerivation {
  all sm: StoredModel | sm.public = none =>
    #({ p: StoredModel | p.derivationOf = sm }) <= 1
}

fact ReachSecretMakesSecret {
  all sm: StoredModel | some t: sm.derivationOf^+ | t in Secret => sm in Secret
}

fact NoSecAfterSecretlessPublic {
  all s: Secret | s.public != none && s.secret = none =>
    all sm: StoredModel | (s in sm.derivationOf*) => sm.secret = none
}

fact CommandUnique {
  all c: Command | one sm: StoredModel | sm.command = c
}

fact InstanceModelMatchesCommand {
  all i: Instance | i.model = { sm: StoredModel | sm.command = i.instanceOf }
}

fact CommandInstanceUniq {
  all c: Command | #( { i: Instance | i.instanceOf = c } ) <= 1
}